From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] source-highlight: rename from sourceHighlight, enable structuredAttrs
Date: Thu, 12 Feb 2026 10:27:29 +0000
Message-ID: <489656.rc2798031303@nixpkgs.nixlore.dev>
In-Reply-To: <489656.rc2796936189@nixpkgs.nixlore.dev>
References: <489656@nixpkgs.nixlore.dev> <489656.rc2796936189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489656#discussion_r2798031303
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1762,6 +1749,7 @@ mapAliases {
>    sourceHanSerifPackages.korean = throw "'sourceHanSerifPackages.korean' has been renamed to/replaced by 'source-han-serif'"; # Converted to throw 2025-10-27
>    sourceHanSerifPackages.simplified-chinese = throw "'sourceHanSerifPackages.simplified-chinese' has been renamed to/replaced by 'source-han-serif'"; # Converted to throw 2025-10-27
>    sourceHanSerifPackages.traditional-chinese = throw "'sourceHanSerifPackages.traditional-chinese' has been renamed to/replaced by 'source-han-serif'"; # Converted to throw 2025-10-27
> +  sourceHighlight = warnAlias "'sourceHighlight' has been renamed to 'source-highlight'" source-highlight; # Added 2026-02-12

When I started creating these rename pr on mass, I didn't add the `warnAlias` at first and got several comments that I should use `warnAlias`. I get your point, but I think this is something that needs general policy discussion instead of per PR bikeshedding.
Can you open an issue on that with the label `9.needs community feedback` describing the problem with the current way of handling package renames and potential solutions?
