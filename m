From: "overby-me" <overby-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: re-export missing builtins in lib
Date: Thu, 22 Jan 2026 17:35:53 +0000
Message-ID: <482743.rc2717931984@nixpkgs.nixlore.dev>
In-Reply-To: <482743.rc2717896650@nixpkgs.nixlore.dev>
References: <482743@nixpkgs.nixlore.dev> <482743.rc2717896650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482743#discussion_r2717931984
X-GitHub-Login: overby-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -419,6 +439,8 @@ let
>          pathType
>          pathIsDirectory
>          pathIsRegularFile
> +        baseNameOf

It is already exported here: [        isPath](https://github.com/noverby/nixpkgs/blob/79ca1595da484a897239ce1b34c071cea16f773c/lib/default.nix#L349)
