From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/matrix-authentication-service: fail read secret file
Date: Thu, 02 Jul 2026 15:39:53 +0000
Message-ID: <537365.c4867546744@nixpkgs.nixlore.dev>
In-Reply-To: <537365@nixpkgs.nixlore.dev>
References: <537365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537365#issuecomment-4867546744
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am definitely in favor of solution 3 because it keeps the hardening provided by `DynamicUser=` and @Ma27 pointed out that it is okay to manually interpolate `$CREDENTIALS_DIRECTORY` as `/run/credentials/${unitName}`.
