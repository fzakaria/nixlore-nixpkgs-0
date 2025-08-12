From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtkclient: init at 2.0.1-unstable-2025-09-26
Date: Tue, 12 Aug 2025 01:23:49 +0000
Message-ID: <432318.rc2268356393@nixpkgs.nixlore.dev>
In-Reply-To: <432318.patch.2c40a3091b1e@nixpkgs.nixlore.dev>
References: <432318@nixpkgs.nixlore.dev> <432318.patch.2c40a3091b1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432318#discussion_r2268356393
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtkclient/package.nix b/pkgs/by-name/mt/mtkclient/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "mtkclient";
> +  version = "2.0.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "bkerler";
> +    repo = "mtkclient";
> +    # No tag for this has been created, but the version in pyproject.toml was bumped.

I recommend you to open an issue with the upstream and ask for them to tag the commit.
