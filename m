From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ohsome-planet: init at 1.1.0
Date: Wed, 20 Aug 2025 05:35:51 +0000
Message-ID: <433363.rc2287030808@nixpkgs.nixlore.dev>
In-Reply-To: <433363.rc2275572221@nixpkgs.nixlore.dev>
References: <433363@nixpkgs.nixlore.dev> <433363.rc2275572221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433363#discussion_r2287030808
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/ohsome-planet/package.nix b/pkgs/by-name/oh/ohsome-planet/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "GIScience";
> +    repo = pname;
> +    rev = "${version}";
> +    # FIXME: I didn't realize how to get the sha256 hash for the source
> +    sha256 = null;

I agree that ideally I would not use such a language but it seems that some people don't hear anything else. I did try in a friendly way numerous times if you scroll up.

I am willing to learn. The learning curve in nix is not easy and the maintainers here are the most hostile I have seen in a long time.

As a counter example when I opened a PR in homebrew there's very friendly and helpful people there like in this example: https://github.com/Homebrew/homebrew-core/pull/211384#issuecomment-2734884411

And I very much appreciate your guidance @yzhou216 but I don't know what @SigmaSquadron feels like achieving in his communication. Again it's alright to criticize any bad choices I have done to improve the codebase but I've mentioned numerous times that I'm new here and don't know yet everything and I wish that long time contributors would act in a way which would help to grow new maintainers and contributors instead.

For example I still don't know how to populate the `mvnHash` field properly and I did try to spend few hours yesterday on it. If you will teach me I will be happy to update [the docs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package) or even to create a github action which will scan for `sha256=null` or `mvnHash=null` and point people on how to fix it.
