From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: document when newer builtins become usable
Date: Wed, 01 Jul 2026 09:16:03 +0000
Message-ID: <537279.rc3504669121@nixpkgs.nixlore.dev>
In-Reply-To: <537279.patch.143f125da8f3@nixpkgs.nixlore.dev>
References: <537279@nixpkgs.nixlore.dev> <537279.patch.143f125da8f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537279#discussion_r3504669121
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/newer-builtins.section.md b/doc/functions/newer-builtins.section.md
> @@ -0,0 +1,39 @@
> +# Using Newer Builtins {#sec-newer-builtins}
> +
> +Newer versions of Nix sometimes create new builtin functions, which can add new functionality or be more efficient versions of existing functions in `lib`.
> +However, these new builtins can only be used in limited ways until they have been supported for a significant period of time by all popular implementations of Nix.

Timeline could be more concrete, cut filler words.

```suggestion
These new builtins can only be used in limited ways until they have been supported by all popular implementations of Nix.
```

Add links to what *popular implementations* refers to.
