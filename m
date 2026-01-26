From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: fix externalPlugins by 'go mod vendor' after 'go generate'
Date: Mon, 26 Jan 2026 19:45:57 +0000
Message-ID: <483923.rc2728996905@nixpkgs.nixlore.dev>
In-Reply-To: <483923.rc2728298181@nixpkgs.nixlore.dev>
References: <483923@nixpkgs.nixlore.dev> <483923.rc2728298181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483923#discussion_r2728996905
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/coredns.nix b/nixos/tests/coredns.nix
> @@ -0,0 +1,42 @@
> [...]
> +              }
> +        '';
> +        package = pkgs.coredns.override {
> +          externalPlugins = [
> +            {
> +              name = "ipecho";
> +              repo = "github.com/Eun/coredns-ipecho";
> +              version = "master";

Done
