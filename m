From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/searx: fix and split into two tests
Date: Fri, 18 Sep 2026 11:13:35 +0000
Message-ID: <564242.rc4046197128@nixpkgs.nixlore.dev>
In-Reply-To: <564242.rc4039680525@nixpkgs.nixlore.dev>
References: <564242@nixpkgs.nixlore.dev> <564242.rc4039680525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564242#discussion_r4046197128
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/searx.nix b/nixos/tests/searx.nix
> @@ -1,103 +1,119 @@
> [...]
> +          )
> +    '';
> +  };
> +
> +  # searx running in uWSGI with nginx as proxy
> +  fancy = runTest {
> +    name = "searx-fancy";
> +    meta = with pkgs.lib.maintainers; {

Ok, done.
