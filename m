From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add enableFIPS feature
Date: Sun, 19 Oct 2025 10:31:20 +0000
Message-ID: <453273.c3419559083@nixpkgs.nixlore.dev>
In-Reply-To: <453273@nixpkgs.nixlore.dev>
References: <453273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453273#issuecomment-3419559083
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What the section means is that you can build other OpenSSL versions to be compatible with the FIPS certified ones, since IIRC the latter has some algorithms usually not included. How I read it, the paragraph is purely about compatibility, not about certification.

From my experience, when you're using FIPS validated algorithms, it's because there's a requirement somewhere that mandates either the use of validated algorithms (which I'd say applies to my field) or the use of certified cryptographic libraries. Using a non-certified version with the FIPS provider is probably fine in the first case as long as someone can validate that you're using these algorithms, while the second case might be required in other constellations, e.g. in US government contracts.
