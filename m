From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agevault: init at 1.1.1
Date: Sun, 28 Dec 2025 08:38:47 +0000
Message-ID: <459756.rc2649561414@nixpkgs.nixlore.dev>
In-Reply-To: <459756.patch.8ef90395ab64@nixpkgs.nixlore.dev>
References: <459756@nixpkgs.nixlore.dev> <459756.patch.8ef90395ab64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459756#discussion_r2649561414
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agevault/package.nix b/pkgs/by-name/ag/agevault/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = {
> +    homepage = "https://github.com/ndavd/agevault";
> +    changelog = "https://github.com/ndavd/agevault/releases/tag/v${finalAttrs.version}";
> +    maintainers = with lib.maintainers; [ srghma ];
> +    mainProgram = "agevault";
> +    description = "Directory encryption tool using age file encryption";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;

Builds fine on darwin—upstream offers darwin binaries for the [release](https://github.com/ndavd/agevault/releases/tag/v1.1.1)—and should build on other unix platforms as well.
```suggestion
    platforms = lib.platforms.unix;
```
