From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inventory of Crypto libraries
Date: Sun, 06 Dec 2026 06:36:05 +0000
Message-ID: <598096.c7453088574@nixpkgs.nixlore.dev>
In-Reply-To: <598096@nixpkgs.nixlore.dev>
References: <598096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598096#issuecomment-7453088574
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ring seems to vendor crypto c code from boringssl, we *really* should not have that if possible...
I added tailscale to the list, but turns out it already does pqc since https://github.com/NixOS/nixpkgs/pull/596873 but the channel did not yet advance for that
