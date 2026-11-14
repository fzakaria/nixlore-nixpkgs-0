From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] LibreSSL: Remove unsupported 4.2, make 4.4 the new default
Date: Sat, 14 Nov 2026 17:12:56 +0000
Message-ID: <583359.c6881257354@nixpkgs.nixlore.dev>
In-Reply-To: <583359@nixpkgs.nixlore.dev>
References: <583359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583359#issuecomment-6881257354
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, found some time and built every direct dependent of libressl and netcat that i could find with a ripgrep and that wasn't marked broken on x86_64-linux. all of them built fine. unless there are objections, i'll merge this pr in a day or two to make sure we get it into this cycle.

for libressl, built: `s6-networking sacc geomyidae got telescope kamid acme-client waynergy gmid litterbox netcat opensmtpd opensmtpd-table-ldap openntpd dillo notemap miktex mydumper`
for netcat, built: `dysnomia postgresqlPackages.omnigres wmbusmeters zapret2 prl-tools restream tinystatus pihole memcachedTestHook.tests twa python3Packages.mirakuru`
