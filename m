From: "karaolidis" <karaolidis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cleanuparr: init at 2.10.12
Date: Sun, 13 Sep 2026 13:15:09 +0000
Message-ID: <561246.rc3999716412@nixpkgs.nixlore.dev>
In-Reply-To: <561246.rc3999459791@nixpkgs.nixlore.dev>
References: <561246@nixpkgs.nixlore.dev> <561246.rc3999459791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561246#discussion_r3999716412
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cleanuparr/package.nix b/pkgs/by-name/cl/cleanuparr/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  meta = {
> +    description = "Advanced download manager for the Servarr ecosystem";
> +    homepage = "https://github.com/Cleanuparr/Cleanuparr";
> +    changelog = "https://github.com/Cleanuparr/Cleanuparr/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ mistyttm ];
> +    mainProgram = "cleanuparr";

Can you double check on your end whether it's lower- or uppercase? I had to use upper when I pulled this patch: https://git.karaolidis.com/karaolidis/nix/src/commit/fc68ebac13272f938ba1e548e7b84fc16f51d6fa/packages/docker/cleanuparr/entrypoint.sh
