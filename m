From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Backport_to_Stable:_opencloud_3.7.0_=E2=86=92_4.1.0?=
Date: Sat, 17 Jan 2026 15:02:40 +0000
Message-ID: <480792.c3763975339@nixpkgs.nixlore.dev>
In-Reply-To: <480792@nixpkgs.nixlore.dev>
References: <480792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480792#issuecomment-3763975339
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not certain, but yes, probably better to not backport the breaking change. (The next stable will be in May, so it will be called 26.05.)

If your sense is that there are substantial security issues, I would @ NixOS/security to give advice on whether to backport or mark stable as vulnerable. (Alternatively, if it is possible to backport only the non-breaking security fixes as patches, that would work too.)
