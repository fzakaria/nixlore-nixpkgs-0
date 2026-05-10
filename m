From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.options: several small performance cleanups
Date: Sun, 10 May 2026 18:19:50 +0000
Message-ID: <517802.rc3215301682@nixpkgs.nixlore.dev>
In-Reply-To: <517802.rc3214861203@nixpkgs.nixlore.dev>
References: <517802@nixpkgs.nixlore.dev> <517802.rc3214861203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517802#discussion_r3215301682
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -498,26 +508,33 @@ rec {
> [...]
> +              showDefs [
> +                first
> +                def
> +              ]
> +            }\n${prioritySuggestion}"
> +          else
> +            first
> +        ) (head defs) (tail defs)).value;

Yeah, I was thinking of trying this. I'll run the numbers later today.
