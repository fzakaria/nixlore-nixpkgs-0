From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nucleus: init at 1
Date: Sat, 02 Aug 2025 19:17:04 +0000
Message-ID: <430432.rc2249364038@nixpkgs.nixlore.dev>
In-Reply-To: <430432.patch.eaa197d9eb71@nixpkgs.nixlore.dev>
References: <430432@nixpkgs.nixlore.dev> <430432.patch.eaa197d9eb71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430432#discussion_r2249364038
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nucleus/package.nix b/pkgs/by-name/nu/nucleus/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  dontWrapGApps = true;
> +  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Unoffical GNOME Periodic Table";

```suggestion
    description = "Unofficial GNOME Periodic Table";
```
