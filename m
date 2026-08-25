From: "timow" <timow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plwm: init at 0.5
Date: Tue, 25 Aug 2026 20:31:02 +0000
Message-ID: <425585.rc3857075541@nixpkgs.nixlore.dev>
In-Reply-To: <425585.rc3813871197@nixpkgs.nixlore.dev>
References: <425585@nixpkgs.nixlore.dev> <425585.rc3813871197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425585#discussion_r3857075541
X-GitHub-Login: timow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plwm/package.nix b/pkgs/by-name/pl/plwm/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    owner = "Seeker04";
> +    repo = "plwm";
> +    tag = "v${version}";
> +    hash = "sha256-BeqANNV3PZZGsEzy3EMtWLbLzFto/ROhLM0jqPVyDCQ=";
> +  };
> +
> +  patches = [
> +    ./001-define-utf8-encoding.patch

Actually, the patch no longer seems to be needed. Removed it.
