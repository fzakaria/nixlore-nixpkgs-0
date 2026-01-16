From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.setuptools-rust: adjust setupHook inclusion condition
Date: Fri, 16 Jan 2026 10:25:35 +0000
Message-ID: <480005.c3759301855@nixpkgs.nixlore.dev>
In-Reply-To: <480005@nixpkgs.nixlore.dev>
References: <480005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480005#issuecomment-3759301855
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes https://github.com/NixOS/nixpkgs/issues/480467 though I can't say I understand why; whenever I see references to `targetPlatform` I suspect something is not quite right :P

(In particular for my use case, cross-compiled `image.repart` images rely on `buildPackages.black` at build time, which exhibits the bug)
