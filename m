From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmaze: init at 1.18.0
Date: Wed, 18 Mar 2026 01:56:08 +0000
Message-ID: <497038.rc2950420721@nixpkgs.nixlore.dev>
In-Reply-To: <497038.patch.dddf4d6a376b@nixpkgs.nixlore.dev>
References: <497038@nixpkgs.nixlore.dev> <497038.patch.dddf4d6a376b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497038#discussion_r2950420721
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tm/tmaze/package.nix b/pkgs/by-name/tm/tmaze/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "An experience combining immensely complex maze-generation algorithms and mind-numbing mazes to solve";
> +    homepage = "https://github.com/ur-fault/TMaze";
> +    license = lib.licenses.free // {
> +      fullName = "Komarek's public license v1";

I cant find the source for this
