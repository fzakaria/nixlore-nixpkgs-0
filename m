From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] source-highlight: rename from sourceHighlight, enable structuredAttrs
Date: Thu, 12 Feb 2026 12:34:20 +0000
Message-ID: <489656.rc2798650607@nixpkgs.nixlore.dev>
In-Reply-To: <489656.rc2796936189@nixpkgs.nixlore.dev>
References: <489656@nixpkgs.nixlore.dev> <489656.rc2796936189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489656#discussion_r2798650607
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1762,6 +1749,7 @@ mapAliases {
>    sourceHanSerifPackages.korean = throw "'sourceHanSerifPackages.korean' has been renamed to/replaced by 'source-han-serif'"; # Converted to throw 2025-10-27
>    sourceHanSerifPackages.simplified-chinese = throw "'sourceHanSerifPackages.simplified-chinese' has been renamed to/replaced by 'source-han-serif'"; # Converted to throw 2025-10-27
>    sourceHanSerifPackages.traditional-chinese = throw "'sourceHanSerifPackages.traditional-chinese' has been renamed to/replaced by 'source-han-serif'"; # Converted to throw 2025-10-27
> +  sourceHighlight = warnAlias "'sourceHighlight' has been renamed to 'source-highlight'" source-highlight; # Added 2026-02-12

> Can you open an issue on that with the label 9.needs community feedback describing the problem with the current way of handling package renames and potential solutions?

If you can show me where the "current way of handling package renames" is documented?

I remember that in the beginning (when I started using NixOS) there were aliases, and eventually they became warnings/errors (after at least one release period). (Removed packages became direct errors, but not aliases.) I don't remember seeing any docs about this process. Going straight to warning for aliases feels like some recent development, presumably by people running nixpkgs-unstable exclusively?
