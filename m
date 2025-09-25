From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Thu, 25 Sep 2025 11:29:38 +0000
Message-ID: <444470.rc2378776753@nixpkgs.nixlore.dev>
In-Reply-To: <444470@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2378776753
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/cygwin/newlib-cygwin/headers.nix b/pkgs/os-specific/cygwin/newlib-cygwin/headers.nix
> @@ -0,0 +1,48 @@
> [...]
> +    rev = "cygwin-${finalAttrs.version}";
> +    hash = "sha256-+WYKwqcDAc7286GzbgKKAxNJCOf3AeNnF8XEVPoor+g=";
> +  };
> +
> +  patches = [
> +    # newer versions of gcc don't like struct winsize being used before being
> +    # declared.
> +    ./fix-winsize.patch

Upstream?
