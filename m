From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orc: fix cross compilation
Date: Tue, 13 Oct 2026 12:18:09 +0000
Message-ID: <573421.r5503369351@nixpkgs.nixlore.dev>
In-Reply-To: <573421@nixpkgs.nixlore.dev>
References: <573421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573421#pullrequestreview-5503369351
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems to work. No rebuilds for native builds, and works on `pkgsCross.gnu32` (executable) and `pkgsCross.aarch64-multiplatform` (not executable), both built on `x86_64-linux`

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
