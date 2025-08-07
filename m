From: "emaiax" <emaiax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: fix pname
Date: Thu, 07 Aug 2025 23:09:49 +0000
Message-ID: <431857.rc2261617269@nixpkgs.nixlore.dev>
In-Reply-To: <431857.rc2261571620@nixpkgs.nixlore.dev>
References: <431857@nixpkgs.nixlore.dev> <431857.rc2261571620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431857#discussion_r2261617269
X-GitHub-Login: emaiax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -40,7 +40,7 @@ in
>    commandLineArgs = finalCommandLineArgs;
>  
>    version = "1.3.9";
> -  pname = "cursor";
> +  pname = "code-cursor";

It works for me because I'm on Darwin, but this change doesn't seem likely to break things in Linux
