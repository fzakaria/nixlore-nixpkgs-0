From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrcsnc: init at 0.1.0
Date: Mon, 15 Sep 2025 10:38:12 +0000
Message-ID: <441933.rc2348573411@nixpkgs.nixlore.dev>
In-Reply-To: <441933.rc2338302409@nixpkgs.nixlore.dev>
References: <441933@nixpkgs.nixlore.dev> <441933.rc2338302409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441933#discussion_r2348573411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lr/lrcsnc/package.nix b/pkgs/by-name/lr/lrcsnc/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-ww+SXy29woGlb120sj1oGb4MIQJzpBCKGpUKYsYxTMk=";
> +
> +  ldflags = [ "-X lrcsnc/internal/setup.version=${finalAttrs.version}" ];
> +
> +  # The tests try to write to a cache or directory that is read-only
> +  doCheck = false;

Can you please update the comment to only mention network then?
