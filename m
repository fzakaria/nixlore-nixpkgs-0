From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] why3find: init at 1.2.0
Date: Tue, 02 Sep 2025 09:56:58 +0000
Message-ID: <439428.rc2315575580@nixpkgs.nixlore.dev>
In-Reply-To: <439428.patch.81d11d122671@nixpkgs.nixlore.dev>
References: <439428@nixpkgs.nixlore.dev> <439428.patch.81d11d122671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439428#discussion_r2315575580
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/why3find/package.nix b/pkgs/by-name/wh/why3find/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    terminal_size
> +    why3
> +    yojson
> +    zmq
> +  ];
> +
> +  meta = {
> +    description = "A Why3 Package Manager";

```suggestion
    description = "Why3 Package Manager";
```
Not start with the definite or an indefinite article
