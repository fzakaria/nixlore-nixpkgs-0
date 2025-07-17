From: "heitorPB" <heitorPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcping-rs: init at 1.2.18
Date: Thu, 17 Jul 2025 13:40:07 +0000
Message-ID: <425909.rc2213381893@nixpkgs.nixlore.dev>
In-Reply-To: <425909.rc2212317933@nixpkgs.nixlore.dev>
References: <425909@nixpkgs.nixlore.dev> <425909.rc2212317933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425909#discussion_r2213381893
X-GitHub-Login: heitorPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcping-rs/package.nix b/pkgs/by-name/tc/tcping-rs/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "TCP Ping (tcping) Utility for Port Reachability.";
> +    homepage = "https://github.com/lvillis/tcping-rs";
> +    license = licenses.mit;
> +  };

1. why `with lib` is discouraged?
2. Added myself as a maintainer.
