From: "penalty1083" <penalty1083@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gephgui-wry: init at 5.4.1
Date: Tue, 23 Dec 2025 12:13:36 +0000
Message-ID: <471304.rc2642996254@nixpkgs.nixlore.dev>
In-Reply-To: <471304.patch.bd69ab7156ca@nixpkgs.nixlore.dev>
References: <471304@nixpkgs.nixlore.dev> <471304.patch.bd69ab7156ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471304#discussion_r2642996254
X-GitHub-Login: penalty1083
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gephgui-wry/package.nix b/pkgs/by-name/ge/gephgui-wry/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "Modular Internet censorship circumvention system designed specifically to deal with national filtering";
> +    homepage = "https://github.com/geph-official/gephgui-wry";
> +    mainProgram = "gephgui-wry";
> +    platforms = lib.platforms.linux;
> +    license = licenses.gpl3Only;

No License file in the repo. Maybe [MPL-2.0](https://github.com/geph-official/gephgui-wry/blob/master/Cargo.toml#L7). Definitely not GPL3.
