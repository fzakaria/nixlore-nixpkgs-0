From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrcsnc: init at 0.1.0
Date: Fri, 12 Sep 2025 08:24:15 +0000
Message-ID: <441933.rc2343407598@nixpkgs.nixlore.dev>
In-Reply-To: <441933.rc2338302409@nixpkgs.nixlore.dev>
References: <441933@nixpkgs.nixlore.dev> <441933.rc2338302409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441933#discussion_r2343407598
X-GitHub-Login: lonerOrz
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

I don't think it's necessary for this software, and it increases maintenance costs.
