From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git{Minimal,SVN,Full,-doc}: move to by-name
Date: Mon, 05 Oct 2026 12:27:48 +0000
Message-ID: <567404.rc4183960496@nixpkgs.nixlore.dev>
In-Reply-To: <567404.rc4126811996@nixpkgs.nixlore.dev>
References: <567404@nixpkgs.nixlore.dev> <567404.rc4126811996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567404#discussion_r4183960496
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitMinimal/package.nix b/pkgs/by-name/gi/gitMinimal/package.nix
> @@ -0,0 +1,15 @@
> +{
> +  git,
> +  stdenv,
> +  curl,
> +  curlMinimal,
> +}:

@philiptaron does copying over the relevant parameters manually have any advantage over @whispersofthedawn's approach of allowing arbitrary arguments and passing through the full set? I'm interpreting "the relevant parameters" as being the things we're particularly expecting downstream users to want to override like `svnSupport` or `withManual`, none of which (I think) are ones `callPackage` could do anything with anyway.
