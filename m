From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add TuringDB package
Date: Sat, 31 Jan 2026 22:26:49 +0000
Message-ID: <485413.rc2750122556@nixpkgs.nixlore.dev>
In-Reply-To: <485413.r3733779259@nixpkgs.nixlore.dev>
References: <485413@nixpkgs.nixlore.dev> <485413.r3733779259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485413#discussion_r2750122556
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turingdb/default.nix b/pkgs/by-name/tu/turingdb/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    aws-sdk-cpp
> +    faiss
> +    zlib
> +  ];
> +
> +  NIX_CFLAGS_COMPILE = [
> +    "-DHEAD_COMMIT_TIMESTAMP=${toString builtins.currentTime}"
> +  ];

```suggestion
  env.NIX_CFLAGS_COMPILE = [
    "-DHEAD_COMMIT_TIMESTAMP=${toString builtins.currentTime}"
  ];
```
