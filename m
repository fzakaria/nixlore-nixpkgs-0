From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] comfyui: init at 0.15.1
Date: Fri, 03 Jul 2026 22:56:07 +0000
Message-ID: <441841.rc3522109671@nixpkgs.nixlore.dev>
In-Reply-To: <441841.patch.26eaf5b1145b@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev> <441841.patch.26eaf5b1145b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841#discussion_r3522109671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/nodes/comfyui-gguf.nix b/pkgs/by-name/co/comfyui/nodes/comfyui-gguf.nix
> @@ -0,0 +1,75 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "city96";
> +    repo = "ComfyUI-GGUF";
> +    rev = "6ea2651e7df66d7585f6ffee804b20e92fb38b8a";
> +    hash = "sha256-/ZwecgxTTMo9J1whdEJci8lEkOy/yP+UmjbpOAA3BvU=";
> +  };
> +
> +  banditSkipChecks = [

We definitely never want to run the bandit linter in our tests as it is an easy cause for breakages on bandit updates that are easily preventable.
