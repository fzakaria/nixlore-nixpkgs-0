From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: document when newer builtins become usable
Date: Wed, 01 Jul 2026 09:13:59 +0000
Message-ID: <537279.rc3504656935@nixpkgs.nixlore.dev>
In-Reply-To: <537279.patch.143f125da8f3@nixpkgs.nixlore.dev>
References: <537279@nixpkgs.nixlore.dev> <537279.patch.143f125da8f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537279#discussion_r3504656935
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/newer-builtins.section.md b/doc/functions/newer-builtins.section.md
> @@ -0,0 +1,39 @@
> [...]
> +The minimum featureset of Nix that Nixpkgs requires is listed in `lib/minfeatures.nix`.
> +In addition to the features explicitly listed, any builtin present in Nix 2.18 is able to be used.
> +An evaluation of Nixpkgs with a version of Nix not supporting the requirements will fail.
> +There is no specific process for adding new required features.
> +
> +The usage of functions not within the required features list has to be done with care.
> +In general, packages must not use the newer builtin themselves.
> +Instead, `lib` can utilize these functions to improve the efficiency of existing functions, while still providing a fallback implementation in Nix for older versions.

`utilize` should be avoided per [styleguide](https://github.com/NixOS/nixpkgs/blob/master/doc/styleguide.md) 

```suggestion
Instead, `lib` can use these functions to improve the efficiency of existing functions, while still providing a fallback implementation in Nix for older versions.
```

Apart from that i think the sentence could be made simpler.
