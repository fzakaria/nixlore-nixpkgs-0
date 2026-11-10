From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trios: init at 1.7.0
Date: Tue, 10 Nov 2026 17:36:26 +0000
Message-ID: <581925.rc4528302914@nixpkgs.nixlore.dev>
In-Reply-To: <581925.patch.4d4b4f706354@nixpkgs.nixlore.dev>
References: <581925@nixpkgs.nixlore.dev> <581925.patch.4d4b4f706354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581925#discussion_r4528302914
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trios/package.nix b/pkgs/by-name/tr/trios/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +    owner = "wispborne";
> +    repo = "TriOS";
> +    # No `v` prefix on upstream tags.
> +    tag = version;
> +    hash = "sha256-x1yY03Cc4b4nj252BAgqnZhsii637SiAeYS82rzYt+0=";
> +  };
> +in
> +flutter347.buildFlutterApplication {

Why the `let ... in` and not just as the attrs of `flutter347.buildflutterApplication (finalAttrs: { ... })`? Or does `buildFlutterApplication` not allow a function instead of an attr set as an argument?
