From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sourceHighlight: rename to source-highlight, cleanup
Date: Tue, 23 Jun 2026 08:30:10 +0000
Message-ID: <534382.rc3458187399@nixpkgs.nixlore.dev>
In-Reply-To: <534382.rc3457779893@nixpkgs.nixlore.dev>
References: <534382@nixpkgs.nixlore.dev> <534382.rc3457779893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534382#discussion_r3458187399
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2077,6 +2077,7 @@ mapAliases {
>    sourceHanSerifPackages.korean = throw "'sourceHanSerifPackages.korean' has been renamed to/replaced by 'source-han-serif'"; # Converted to throw 2025-10-27
>    sourceHanSerifPackages.simplified-chinese = throw "'sourceHanSerifPackages.simplified-chinese' has been renamed to/replaced by 'source-han-serif'"; # Converted to throw 2025-10-27
>    sourceHanSerifPackages.traditional-chinese = throw "'sourceHanSerifPackages.traditional-chinese' has been renamed to/replaced by 'source-han-serif'"; # Converted to throw 2025-10-27
> +  sourceHighlight = throw "'sourceHilight' has been renamed to/replaced by 'source-highlight'"; # Converted to throw 2026-06-30

Done.
