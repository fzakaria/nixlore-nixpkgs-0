From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lelwel: init at 0.10.0
Date: Sun, 17 Aug 2025 21:39:21 +0000
Message-ID: <434545.rc2281030041@nixpkgs.nixlore.dev>
In-Reply-To: <434545.patch.f97b7d9f07e3@nixpkgs.nixlore.dev>
References: <434545@nixpkgs.nixlore.dev> <434545.patch.f97b7d9f07e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434545#discussion_r2281030041
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lelwel/package.nix b/pkgs/by-name/le/lelwel/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  meta = {
> +    description = "Resilient LL(1) parser generator for Rust";
> +    longDescription = ''
> +      Lelwel (Language for Extended LL(1) parsing With Error resilience and Lossless syntax trees)
> +      generates recursive descent parsers for Rust using LL(1) grammars
> +      with extensions for direct left recursion, operator precedence,
> +      semantic predicates, semantic actions, and a restricted ordered choice.

```suggestion
      Lelwel (Language for Extended LL(1) parsing With Error
      resilience and Lossless syntax trees) generates recursive
      descent parsers for Rust using LL(1) grammars with extensions
      for direct left recursion, operator precedence, semantic
      predicates, semantic actions, and a restricted ordered choice.
```

Cleanup
