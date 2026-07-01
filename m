From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: document when newer builtins become usable
Date: Wed, 01 Jul 2026 06:51:10 +0000
Message-ID: <537279.rc3503831241@nixpkgs.nixlore.dev>
In-Reply-To: <537279.rc3503675652@nixpkgs.nixlore.dev>
References: <537279@nixpkgs.nixlore.dev> <537279.rc3503675652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537279#discussion_r3503831241
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/newer-builtins.section.md b/doc/functions/newer-builtins.section.md
> @@ -0,0 +1,38 @@
> +# Using Newer Builtins {#sec-newer-builtins}
> +
> +Newer versions of Nix sometimes create new builtin functions, which can add new functionality or be more efficient versions of existing functions in `lib`.
> +However, these new builtins can only be used in limited ways for a significant period of time after they were added.
> +This is because of Nixpkgs' compatibility promise with older versions of Nix.
> +
> +The oldest version of Nix that Nixpkgs supports is listed in `lib/minfeatures.nix`.

Thanks for explaining. I've added a comment to the file to make this more clear from a quick lookthrough.
