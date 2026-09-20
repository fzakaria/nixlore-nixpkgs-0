From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steve: init at 1.5.2
Date: Sun, 20 Sep 2026 04:26:39 +0000
Message-ID: <564960.rc4056108158@nixpkgs.nixlore.dev>
In-Reply-To: <564960.r5259520034@nixpkgs.nixlore.dev>
References: <564960@nixpkgs.nixlore.dev> <564960.r5259520034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564960#discussion_r4056108158
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steve/test.nix b/pkgs/by-name/st/steve/test.nix
> @@ -0,0 +1,33 @@
> +{ steve }:

This should just be in the tests directory and ran from there instead of doing this import thing
