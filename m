From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuke-references: replace perl with sed, add tests and documentation
Date: Sat, 29 Aug 2026 14:39:07 +0000
Message-ID: <549486.rc3886850605@nixpkgs.nixlore.dev>
In-Reply-To: <549486.patch.e6356e1c28f6@nixpkgs.nixlore.dev>
References: <549486@nixpkgs.nixlore.dev> <549486.patch.e6356e1c28f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549486#discussion_r3886850605
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -103,3 +103,61 @@ replaceVarsWith {
> [...]
> +
> +  postFixup = ''
> +    nuke-refs -e "$out" -e "${libbar}" "$out/lib/baz.so"
> +  '';
> +}
> +```
> +
> +`$out/lib/baz.so` links against `libbar`, so `libbar` is still needed at runtime.

Should be a bullet list. Markdown doesn't respect single line breaks. This would render as one big wall of text.
