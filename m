From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: re-export missing builtins in lib
Date: Thu, 22 Jan 2026 17:26:45 +0000
Message-ID: <482743.rc2717896650@nixpkgs.nixlore.dev>
In-Reply-To: <482743.patch.cb9cd986c90c@nixpkgs.nixlore.dev>
References: <482743@nixpkgs.nixlore.dev> <482743.patch.cb9cd986c90c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482743#discussion_r2717896650
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -419,6 +439,8 @@ let
>          pathType
>          pathIsDirectory
>          pathIsRegularFile
> +        baseNameOf

How about isPath ? Is it missing?
