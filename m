From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored OpenSSL libraries
Date: Fri, 16 Oct 2026 19:16:31 +0000
Message-ID: <570550.c6222911158@nixpkgs.nixlore.dev>
In-Reply-To: <570550@nixpkgs.nixlore.dev>
References: <570550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570550#issuecomment-6222911158
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao @joshniemela @thomasjm @taranarmo @7c6f434c @wegank Hello Julia maintainers, could you please take a look at your packages and see if you can devendor openssl from your package? It is not up to date.
https://nvd.nist.gov/vuln/search?cpeFilterMode=cpe&cpeName=cpe:2.3:a:openssl:openssl:3.5.6:*:*:*:*:*:*:*&resultType=records

@liberodark Could you take a look at pgsql-tools and getting the vendored openssl devendored/updated? It is very out of date.
https://nvd.nist.gov/vuln/search?cpeFilterMode=cpe&cpeName=cpe:2.3:a:openssl:openssl:3.0.2:*:*:*:*:*:*:*&resultType=records
