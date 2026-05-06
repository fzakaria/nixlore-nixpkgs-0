From: "ZachDavies" <ZachDavies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.openwakeword: init at 0.6.0
Date: Wed, 06 May 2026 00:47:20 +0000
Message-ID: <516731.c4384290625@nixpkgs.nixlore.dev>
In-Reply-To: <516731@nixpkgs.nixlore.dev>
References: <516731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516731#issuecomment-4384290625
X-GitHub-Login: ZachDavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added most of your suggestions, only     dest="$out/${python.sitePackages}/openwakeword/resources/models
was problematic and i had to use dest=$(find $out -type d -name openwakeword -path "*/site-packages/*")/resources/models instead.
everything else i changed as you advised.
Please look it over again at your convenience and tell me if anything else needs to be changed.
Thanks again.
