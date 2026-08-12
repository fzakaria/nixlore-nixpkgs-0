From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.9.8
Date: Wed, 12 Aug 2026 21:44:11 +0000
Message-ID: <550774.rc3770562765@nixpkgs.nixlore.dev>
In-Reply-To: <550774.rc3770378924@nixpkgs.nixlore.dev>
References: <550774@nixpkgs.nixlore.dev> <550774.rc3770378924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550774#discussion_r3770562765
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
> @@ -0,0 +1,230 @@
> [...]
> +  pname = "prime-agent";
> +  version = "0.7.1";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "PrimeIntellect-ai";
> +    repo = "prime-agent";
> +    rev = "95afd319a78ae017a41241d50b013d656a0685ce";

I have only observed a commit rev being used when the project does not have tags in nixpkgs, otherwise the tag is used. I guess any risk of the tag moving is mitigated by the `hash`. And not sure if the `nixpkgs-update` bot handles the tag with commit sha pinning out of the box
