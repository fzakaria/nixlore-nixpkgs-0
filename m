From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.15.0 -> 8.18.0
Date: Fri, 10 Jul 2026 14:49:16 +0000
Message-ID: <538739.rc3559811088@nixpkgs.nixlore.dev>
In-Reply-To: <538739.patch.e3e2bc8c6fd7@nixpkgs.nixlore.dev>
References: <538739@nixpkgs.nixlore.dev> <538739.patch.e3e2bc8c6fd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538739#discussion_r3559811088
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -67,12 +72,29 @@ let
> [...]
> +        src
> +        version
> +        patches
> +        ;
>        inherit pnpm;
>        fetcherVersion = 4;
> -      hash = "sha256-WmDSa4PrASaqs8X68LYaPBeE+i+Jh3FfWF30SseN74Y=";
> +      hash = "sha256-CG1j+t9jLKZgRVFuW9Mo7yBxKGzLu0bmE21t7NDLoVM=";

I get hash mismatch here: (I'm building on top of `master` if that's relevant)
```
         specified: sha256-CG1j+t9jLKZgRVFuW9Mo7yBxKGzLu0bmE21t7NDLoVM=
            got:    sha256-i0LlB1EN3sReElmUyr2qWahqWQyZkrVsa7iJExWfmdU=
```
