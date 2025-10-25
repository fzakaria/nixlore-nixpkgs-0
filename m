From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaitai-struct-cpp-stl-runtime: init at 0.11
Date: Sat, 25 Oct 2025 00:53:19 +0000
Message-ID: <454243.rc2462298635@nixpkgs.nixlore.dev>
In-Reply-To: <454243.patch.3488184ee710@nixpkgs.nixlore.dev>
References: <454243@nixpkgs.nixlore.dev> <454243.patch.3488184ee710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454243#discussion_r2462298635
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kaitai-struct-cpp-stl-runtime/package.nix b/pkgs/by-name/ka/kaitai-struct-cpp-stl-runtime/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    zlib.dev
> +    gtest
> +  ];
> +
> +  strictDeps = true;
> +
> +  pkgconfigItems = [
> +    (makePkgconfigItem rec {

Can you open up at least an issue upstream (PR would be ideal, but not a blocker) asking them to do pkg config too?

Can then link the issue/PR here.
