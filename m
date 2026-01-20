From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.sphinx: remove unused dependencies
Date: Tue, 20 Jan 2026 05:47:00 +0000
Message-ID: <478624.rc2706846142@nixpkgs.nixlore.dev>
In-Reply-To: <478624.patch.16aa50099ecd@nixpkgs.nixlore.dev>
References: <478624@nixpkgs.nixlore.dev> <478624.patch.16aa50099ecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478624#discussion_r2706846142
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
> @@ -32,11 +32,8 @@
>  
>    # check phase
>    defusedxml,
> -  filelock,
> -  html5lib,
>    pytestCheckHook,
>    pytest-xdist,
> -  typing-extensions,

Seems like this is a necessary dependency
