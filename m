From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/bird-lg: init
Date: Sat, 11 Oct 2025 08:20:26 +0000
Message-ID: <447460.rc2422605135@nixpkgs.nixlore.dev>
In-Reply-To: <447460.patch.40af8b4641fb@nixpkgs.nixlore.dev>
References: <447460@nixpkgs.nixlore.dev> <447460.patch.40af8b4641fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447460#discussion_r2422605135
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bird-lg.nix b/nixos/tests/bird-lg.nix
> @@ -0,0 +1,83 @@
> [...]
> +    };
> +  };
> +in
> +{
> +  name = "bird-lg";
> +  meta = {
> +    maintainers = [
> +      pkgs.lib.maintainers.e1mo

You can actually get `lib` as argument for the file.
