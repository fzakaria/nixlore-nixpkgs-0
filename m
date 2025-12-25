From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coq-tools: remove siraben from maintainers
Date: Thu, 25 Dec 2025 11:54:42 +0000
Message-ID: <472988.rc2646906451@nixpkgs.nixlore.dev>
In-Reply-To: <472988.rc2638403331@nixpkgs.nixlore.dev>
References: <472988@nixpkgs.nixlore.dev> <472988.rc2638403331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472988#discussion_r2646906451
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -102,6 +102,7 @@ mapAliases {
>    CommonMark = throw "'CommonMark' has been renamed to/replaced by 'commonmark'"; # Converted to throw 2025-10-29
>    ConfigArgParse = throw "'ConfigArgParse' has been renamed to/replaced by 'configargparse'"; # Converted to throw 2025-10-29
>    configshell = throw "'configshell' has been renamed to/replaced by 'configshell-fb'"; # Converted to throw 2025-10-29
> +  coq-tools = throw "coq-tools has been removed"; # added 2025-12-21

Or can I just remove myself from maintainers for the package? I don't want to maintain it anymore.
