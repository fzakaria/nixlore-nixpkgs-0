From: "mmkaram" <mmkaram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dedoc: init at 0.2.8
Date: Mon, 20 Oct 2025 04:46:41 +0000
Message-ID: <453352.rc2443805285@nixpkgs.nixlore.dev>
In-Reply-To: <453352.rc2443562136@nixpkgs.nixlore.dev>
References: <453352@nixpkgs.nixlore.dev> <453352.rc2443562136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453352#discussion_r2443805285
X-GitHub-Login: mmkaram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dedoc/package.nix b/pkgs/by-name/de/dedoc/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "0.2.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "toiletbril";
> +    repo = "dedoc";
> +    tag = finalAttrs.version;
> +    hash = "sha256-edMq/UIHMRHgvML7iv0AhnU+z/4RYlTeKCcV+EhBels=";
> +  };

Oh, fair, I hadn't noitced that, thank you!
