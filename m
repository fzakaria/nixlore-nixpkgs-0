From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove unused let bindings and @args
Date: Wed, 29 Apr 2026 21:47:44 +0000
Message-ID: <514611.rc3164368601@nixpkgs.nixlore.dev>
In-Reply-To: <514611.patch.aaf956a540a9@nixpkgs.nixlore.dev>
References: <514611@nixpkgs.nixlore.dev> <514611.patch.aaf956a540a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514611#discussion_r3164368601
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtorrent/default.nix b/pkgs/build-support/fetchtorrent/default.nix
> @@ -57,31 +57,6 @@ let
>    #
>    # This warning was introduced for 25.11, so we can remove handling of the
>    # `flatten` argument once that release is no longer supported.

?
