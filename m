From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dub-to-nix: set pname, version=0.0.1
Date: Thu, 05 Feb 2026 21:20:45 +0000
Message-ID: <487342.rc2771209833@nixpkgs.nixlore.dev>
In-Reply-To: <487342.rc2771201617@nixpkgs.nixlore.dev>
References: <487342@nixpkgs.nixlore.dev> <487342.rc2771201617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487342#discussion_r2771209833
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dlang/dub-to-nix/default.nix b/pkgs/build-support/dlang/dub-to-nix/default.nix
> @@ -15,6 +15,8 @@ let
>  in
>  runCommand "dub-to-nix"
>    {
> +    pname = "dub-to-nix";
> +    version = "0.0.1";

ah interesting. good to know. will change. thanks!
