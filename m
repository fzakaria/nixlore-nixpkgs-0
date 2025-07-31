From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.intel-extension-for-pytorch: init at 2.7.0
Date: Thu, 31 Jul 2025 16:50:34 +0000
Message-ID: <429869.rc2245904134@nixpkgs.nixlore.dev>
In-Reply-To: <429869.patch.18d6c0134c50@nixpkgs.nixlore.dev>
References: <429869@nixpkgs.nixlore.dev> <429869.patch.18d6c0134c50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429869#discussion_r2245904134
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/intel-extension-for-pytorch/default.nix b/pkgs/development/python-modules/intel-extension-for-pytorch/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "intel";
> +    repo = "intel-extension-for-pytorch";
> +    tag = "v${version}+cpu";
> +    fetchSubmodules = true;
> +    # leaveDotGit = true;
> +    deepClone = true;

may I ask what these are for?
