From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onefetch: 2.26.1 -> 2.27.1
Date: Sun, 29 Mar 2026 08:06:47 +0000
Message-ID: <502826.rc3005867657@nixpkgs.nixlore.dev>
In-Reply-To: <502826.rc3005866400@nixpkgs.nixlore.dev>
References: <502826@nixpkgs.nixlore.dev> <502826.rc3005866400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502826#discussion_r3005867657
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onefetch/package.nix b/pkgs/by-name/on/onefetch/package.nix
> @@ -16,16 +16,16 @@ let
> [...]
>    pname = "onefetch";
> -  version = "2.26.1";
> +  version = "2.27.1";
>  
>    src = fetchFromGitHub {
>      owner = "o2sh";
>      repo = "onefetch";
>      rev = finalAttrs.version;

This is completely optional in this PR, but since you already touched the file, I guess if you don't mind we can change this too.
