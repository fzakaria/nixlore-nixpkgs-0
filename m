From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Sun, 11 Oct 2026 23:00:13 +0000
Message-ID: <438725.rc4243612755@nixpkgs.nixlore.dev>
In-Reply-To: <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r4243612755
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/atlantis.nix b/nixos/tests/atlantis.nix
> @@ -0,0 +1,161 @@
> [...]
> +      input = "hello-atlantis"
> +    }
> +  '';
> +in
> +{
> +  name = "atlantis";
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [

can we just inherit it from pkgs or the module instead of specifying it again?
