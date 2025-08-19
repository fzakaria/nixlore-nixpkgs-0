From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldap: lldap 0.6.1 -> 0.6.2
Date: Tue, 19 Aug 2025 17:57:14 +0000
Message-ID: <425918.rc2285949108@nixpkgs.nixlore.dev>
In-Reply-To: <425918.rc2285936724@nixpkgs.nixlore.dev>
References: <425918@nixpkgs.nixlore.dev> <425918.rc2285936724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425918#discussion_r2285949108
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/lldap/package.nix b/pkgs/by-name/ll/lldap/package.nix
> @@ -3,29 +3,31 @@
> [...]
>        rev = "v${version}";
> -      hash = "sha256-iQ+Vv9kx/pWHoa/WZChBK+FD2r1avzWWz57bnnzRjUg=";
> +      hash = "sha256-UBQWOrHika8X24tYdFfY8ETPh9zvI7/HV5j4aK8Uq+Y=";
>      };
>  
> -    cargoHash = "sha256-qXYgr9uRswuo9hwVROUX9KUKpkzR0VEcXImbdyOgxsY=";
> -
> +    useFetchCargoVendor = true;

I did look at the build issues but must have missed the root cause. I’ll take care of that.
