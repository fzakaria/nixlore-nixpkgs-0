From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutter: fix cross compilation splicing
Date: Thu, 28 May 2026 22:44:45 +0000
Message-ID: <525259.c4568947720@nixpkgs.nixlore.dev>
In-Reply-To: <525259@nixpkgs.nixlore.dev>
References: <525259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525259#issuecomment-4568947720
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to cross-compile mutter on x86-64 for aarch64 (`.#pkgsCross.aarch64-multiplatform.mutter`), I also need the fix in https://github.com/NixOS/nixpkgs/pull/523487 for libglycin
