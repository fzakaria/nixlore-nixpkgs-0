From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Tue, 29 Sep 2026 20:27:36 +0000
Message-ID: <438725.rc4137986640@nixpkgs.nixlore.dev>
In-Reply-To: <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r4137986640
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/atlantis.nix b/nixos/tests/atlantis.nix
> @@ -0,0 +1,158 @@
> [...]
> +      input = "hello-atlantis"
> +    }
> +  '';
> +in
> +{
> +  name = "atlantis";
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ jwygoda ];

you can add me to this list as well since I already maintain the package and I'll switch over from my homemade module to this one.
