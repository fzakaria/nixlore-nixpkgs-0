From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kasane: init at 0.6.0
Date: Mon, 06 Apr 2026 05:58:55 +0000
Message-ID: <504588.rc3038122172@nixpkgs.nixlore.dev>
In-Reply-To: <504588.rc3006744561@nixpkgs.nixlore.dev>
References: <504588@nixpkgs.nixlore.dev> <504588.rc3006744561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504588#discussion_r3038122172
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kasane/package.nix b/pkgs/by-name/ka/kasane/package.nix
> @@ -0,0 +1,106 @@
> +{
> +  lib,
> +  stdenv,

> Switching to stdenvNoCC would only affect the binding name, not the build.

My opinion is, `stdenvNoCC` is kind of a bad name.  There should have been `stdenv` (does not contain the C compiler) and `stdenvWithCC` (includes the C compiler) instead.  Therefore, the default should be using the one what doesn't have the C compiler.

Feel free to disagree, but that's just my opinion.
