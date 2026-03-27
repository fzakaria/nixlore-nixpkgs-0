From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sandbox-runtime: init at 0.0.43
Date: Fri, 27 Mar 2026 20:27:56 +0000
Message-ID: <504139.rc3003051210@nixpkgs.nixlore.dev>
In-Reply-To: <504139.patch.c4a974fdb9d4@nixpkgs.nixlore.dev>
References: <504139@nixpkgs.nixlore.dev> <504139.patch.c4a974fdb9d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504139#discussion_r3003051210
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sandbox-runtime/package.nix b/pkgs/by-name/sa/sandbox-runtime/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  meta = {
> +    description = "Lightweight sandboxing tool for enforcing filesystem and network restrictions on arbitrary processes at the OS level, without requiring a container";
> +    changelog = "https://github.com/anthropic-experimental/sandbox-runtime/releases/tag/${finalAttrs.src.tag}";
> +    homepage = "https://github.com/anthropic-experimental/sandbox-runtime";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ GaetanLepage ];
> +    mainProgram = "srt";
> +    platforms = lib.platforms.all;

only linux and darwin?
