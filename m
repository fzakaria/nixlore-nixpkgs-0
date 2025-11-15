From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Sat, 15 Nov 2025 23:42:53 +0000
Message-ID: <459868.rc2530506197@nixpkgs.nixlore.dev>
In-Reply-To: <459868.rc2530414769@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev> <459868.rc2530414769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#discussion_r2530506197
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -167,6 +167,13 @@ lib.mapAttrs mkLicense (
>        fullName = "Apache License 2.0";
>      };
>  
> +    babble = {

For future proofing, I would agree about adding `1` as a suffix here
