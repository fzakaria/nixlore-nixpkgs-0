From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Sat, 02 May 2026 05:12:56 +0000
Message-ID: <515744.c4363025088@nixpkgs.nixlore.dev>
In-Reply-To: <515744@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#issuecomment-4363025088
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing that out. I missed #441841 when opening this and called it out in the PR body.

My read: #441841 has valuable prior work on runtime ergonomics, custom-node packaging, ComfyUI-GGUF, and the broader module/security story. This PR is narrower and more current: ComfyUI 0.20.1, current dependency pins, local build/smoke/update-script validation, and nixpkgs-review-gha.

I borrowed the low-risk package ergonomics from #441841, especially writable XDG runtime defaults and an in-package help smoke test, while leaving custom nodes / NixOS module work for follow-up or coordination with @06kellyjac.
