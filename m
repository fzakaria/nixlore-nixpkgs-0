From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moneydance: Allow overriding the JVM
Date: Fri, 05 Sep 2025 00:10:42 +0000
Message-ID: <439592.rc2323781208@nixpkgs.nixlore.dev>
In-Reply-To: <439592.rc2318908789@nixpkgs.nixlore.dev>
References: <439592@nixpkgs.nixlore.dev> <439592.rc2318908789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439592#discussion_r2323781208
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
> @@ -4,15 +4,17 @@
>    buildPackages,
>    fetchzip,
>    makeWrapper,
> +  glib,
>    openjdk23,
> +  clientJdk ? openjdk23.override { enableJavaFX = true; },

Extremely friendly ping @SuperSandro2000. Does that answer your question(s)?
