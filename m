From: "spreetin" <spreetin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsmb2: init at 6.2
Date: Sat, 21 Feb 2026 18:16:22 +0000
Message-ID: <492526.rc2836427909@nixpkgs.nixlore.dev>
In-Reply-To: <492526.rc2835565726@nixpkgs.nixlore.dev>
References: <492526@nixpkgs.nixlore.dev> <492526.rc2835565726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492526#discussion_r2836427909
X-GitHub-Login: spreetin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsmb2/fix_version.patch b/pkgs/by-name/li/libsmb2/fix_version.patch
> @@ -0,0 +1,14 @@
> [...]
> +   else()
> +     project(libsmb2
> +             LANGUAGES C
> +-            VERSION 6.1.0
> ++            VERSION 6.2.0
> +     )  
> +-    set(VERSION 6.1.0)
> ++    set(VERSION 6.2.0)

True. I'll try that out tomorrow and update the PR if it works out.
