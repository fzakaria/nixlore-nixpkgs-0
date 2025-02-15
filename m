From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Sat, 15 Feb 2025 17:38:50 +0000
Message-ID: <341215.c2661019126@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#issuecomment-2661019126
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@evq I like how you packaged many domU things, it would be great to merge our work, because my packaging of many things will only work for dom0, I would like to collaborate.

I see that you managed to use qubes-builder, this solves a great PITA for me, as I have tried to package systems using pure nix builder, and it didn't work well. Maybe a path forward for dom0 qubes would be to use qubes-builder too, and then re-package resulting rpm, as qubes-stubdom-vmm-xen derivation does.
