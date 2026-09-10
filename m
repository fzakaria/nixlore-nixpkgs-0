From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add upmpdcli (and dependencies)
Date: Thu, 10 Sep 2026 15:29:03 +0000
Message-ID: <438210.rc3980730014@nixpkgs.nixlore.dev>
In-Reply-To: <438210.rc2404267328@nixpkgs.nixlore.dev>
References: <438210@nixpkgs.nixlore.dev> <438210.rc2404267328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438210#discussion_r3980730014
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnpupnp/package.nix b/pkgs/by-name/li/libnpupnp/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = pname;
> +    };
> +  };
> +
> +  meta = {

@dguibert same comment as h7x4
