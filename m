From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] honeyfetch: init at 1.5.0
Date: Mon, 04 Aug 2025 13:52:36 +0000
Message-ID: <430924.rc2251569033@nixpkgs.nixlore.dev>
In-Reply-To: <430924.patch.3b24ca134a58@nixpkgs.nixlore.dev>
References: <430924@nixpkgs.nixlore.dev> <430924.patch.3b24ca134a58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430924#discussion_r2251569033
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/honeyfetch/package.nix b/pkgs/by-name/ho/honeyfetch/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  cargoHash = "sha256-u+OF4ali7GoHktY8jihgqUQ+4kFuKQNbiaRUdOJrQfA=";
> +
> +  buildInputs = [libdrm];
> +
> +  meta = {
> +    description = "A classy neofetch but in Rust";
> +    homepage = "https://gitlab.com/ahoneybun/honeyfetch";
> +    license = lib.licenses.gpl3Plus;

```suggestion
    license = lib.licenses.agpl3Plus;
```

It seems clarified AGPL in your repository
