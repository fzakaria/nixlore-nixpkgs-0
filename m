From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivan: 059-unstable-2025-02-20 -> 059-unstable-2026-10-15
Date: Tue, 13 Oct 2026 14:20:09 +0000
Message-ID: <573510.c6147689301@nixpkgs.nixlore.dev>
In-Reply-To: <573510@nixpkgs.nixlore.dev>
References: <573510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573510#issuecomment-6147689301
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix log -f . ivan.ivanDesktop` had that message, it wasn't actually within the `ivan` drv itself. Which means if you had the desktop entry cached (i didn't) it'd not visibly complain, and certainly not in the `ivan` build log because that is a different drv
