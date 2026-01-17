From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Backport_to_Stable:_opencloud_3.7.0_=E2=86=92_4.1.0?=
Date: Sat, 17 Jan 2026 00:33:08 +0000
Message-ID: <480792.c3762361179@nixpkgs.nixlore.dev>
In-Reply-To: <480792@nixpkgs.nixlore.dev>
References: <480792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480792#issuecomment-3762361179
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.0.0 contained 1 breaking change: the addition of a new required config option (opencloud-eu/opencloud#1692). This is unrelated to the security fixes mentioned.

The security fixes linked are 1 High and 2 Moderate-severity. I suspect the High is unlikely to be exploitable in this context (CLI-only bug), but I haven't checked all of opencloud's dependencies that use that package (there were a few).
