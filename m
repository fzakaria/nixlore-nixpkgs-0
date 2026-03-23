From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drift: init at 0.6.1
Date: Mon, 23 Mar 2026 22:37:23 +0000
Message-ID: <501529.rc2977990796@nixpkgs.nixlore.dev>
In-Reply-To: <501529.patch.19332d1728a8@nixpkgs.nixlore.dev>
References: <501529@nixpkgs.nixlore.dev> <501529.patch.19332d1728a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501529#discussion_r2977990796
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drift/package.nix b/pkgs/by-name/dr/drift/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    hash = "sha256-CDQEeP/ZEr4rQcNjMMK692+45E8OCzkDp1JNlJVuokc=";
> +  };
> +
> +  vendorHash = "sha256-FsNa9qp2MnPk1onv/O13mFi+82yP7D4LdILZsNzHs+4=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

```suggestion
```
`-s` implies `-w`.
https://tip.golang.org/doc/go1.22#linker
