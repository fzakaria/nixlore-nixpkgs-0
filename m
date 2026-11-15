From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.bodymiscale: 2026.11.0 -> 2026.11.1
Date: Sun, 15 Nov 2026 21:28:36 +0000
Message-ID: <588701.rc4580313861@nixpkgs.nixlore.dev>
In-Reply-To: <588701.patch.1e70ffa1b1b4@nixpkgs.nixlore.dev>
References: <588701@nixpkgs.nixlore.dev> <588701.patch.1e70ffa1b1b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588701#discussion_r4580313861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix b/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix
> @@ -9,13 +9,13 @@
> [...]
>      inherit owner;
>      repo = domain;
>      rev = version;
> -    hash = "sha256-XuDPSvFjy5CcDcNzx8uXGGh1cbSiZnf3ky++6YDzmYE=";
> +    hash = "sha256-vHt2+TPjGuW6RMNcHTABCTeyjsQQd9jM9oynACY9SiU=";
>    };
>  
>    dependencies = [

@justinas can you open a PR where the tests are executed?

https://github.com/dckiller51/bodymiscale/tree/main/tests
