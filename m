From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goal: init at 1.7.0
Date: Fri, 19 Jun 2026 16:02:17 +0000
Message-ID: <510789.rc3443529122@nixpkgs.nixlore.dev>
In-Reply-To: <510789.patch.9f035d2d7146@nixpkgs.nixlore.dev>
References: <510789@nixpkgs.nixlore.dev> <510789.patch.9f035d2d7146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510789#discussion_r3443529122
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goal/package.nix b/pkgs/by-name/go/goal/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Embeddable array programming language";
> +    homepage = "https://codeberg.org/anaseto/goal";
> +    changelog = "https://codeberg.org/anaseto/goal/src/branch/master/CHANGES.md";

```suggestion
    changelog = "https://codeberg.org/anaseto/goal/src/tag/${finalAttrs.src.tag}/CHANGES.md";
```

So it only goes up to the current version.
