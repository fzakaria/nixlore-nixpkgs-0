From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitfetch: init at 1.2.1
Date: Thu, 23 Oct 2025 18:08:01 +0000
Message-ID: <454978.rc2456541191@nixpkgs.nixlore.dev>
In-Reply-To: <454978.patch.6c8c69dd58b7@nixpkgs.nixlore.dev>
References: <454978@nixpkgs.nixlore.dev> <454978.patch.6c8c69dd58b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454978#discussion_r2456541191
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitfetch/package.nix b/pkgs/by-name/gi/gitfetch/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A neofetch-style CLI tool for git provider statistics";
> +    homepage = "https://github.com/Matars/gitfetch";
> +    mainProgram = "gitfetch";
> +    license = lib.licenses.gpl2;

Forgot we are not supposed to use the base license definition anymore, should be `lib.licenses.gpl2Only` I believe ([LICENSE](https://github.com/Matars/gitfetch/blob/main/LICENSE) and [README](https://github.com/Matars/gitfetch/tree/main?tab=readme-ov-file#license)).
