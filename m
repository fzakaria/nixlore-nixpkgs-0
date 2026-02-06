From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_shrinkray:_25.9.1-unstable-2025-09-11_=E2=86=92?= =?utf-8?q?_26.1.1.0?=
Date: Fri, 06 Feb 2026 05:16:42 +0000
Message-ID: <483827.rc2772333128@nixpkgs.nixlore.dev>
In-Reply-To: <483827.patch.9a5b491bc0cb@nixpkgs.nixlore.dev>
References: <483827@nixpkgs.nixlore.dev> <483827.patch.9a5b491bc0cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483827#discussion_r2772333128
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-plotext/default.nix b/pkgs/development/python-modules/textual-plotext/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    plotext
> +    textual
> +  ];
> +
> +  meta = {
> +    description = "Textual widget wrapper for the Plotext plotting library";
> +    homepage = "https://github.com/Textualize/textual-plotext";
> +    changelog = "https://github.com/Textualize/textual-plotext/blob/main/ChangeLog.md";

```suggestion
    changelog = "https://github.com/Textualize/textual-plotext/blob/${src.tag}/ChangeLog.md";
```
