From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webdev: init at 3.8.1
Date: Tue, 21 Apr 2026 01:08:40 +0000
Message-ID: <491088.rc3114473317@nixpkgs.nixlore.dev>
In-Reply-To: <491088.patch.96471db37dd3@nixpkgs.nixlore.dev>
References: <491088@nixpkgs.nixlore.dev> <491088.patch.96471db37dd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491088#discussion_r3114473317
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webdev/package.nix b/pkgs/by-name/we/webdev/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  meta = {
> +    mainProgram = "webdev";
> +    homepage = "https://dart.dev/tools/webdev";
> +    description = "A command-line tool for developing and deploying web applications with Dart";

```suggestion
    description = "Command-line tool for developing and deploying web applications with Dart";
```

Ref: https://github.com/NixOS/nixpkgs/pull/491088#discussion_r2893219341
