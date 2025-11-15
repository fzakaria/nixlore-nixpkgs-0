From: "thomas-zahner" <thomas-zahner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yutto: fix build by applying unreleased patch
Date: Sat, 15 Nov 2025 16:00:30 +0000
Message-ID: <461886.rc2529973174@nixpkgs.nixlore.dev>
In-Reply-To: <461886.rc2529967644@nixpkgs.nixlore.dev>
References: <461886@nixpkgs.nixlore.dev> <461886.rc2529967644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461886#discussion_r2529973174
X-GitHub-Login: thomas-zahner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yutto/package.nix b/pkgs/by-name/yu/yutto/package.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  pkgs,

Makes a lot of sense, thanks :+1: 
I squashed it into the single commit
