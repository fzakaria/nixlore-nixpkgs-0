From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add upmpdcli (and dependencies)
Date: Sun, 05 Oct 2025 04:23:26 +0000
Message-ID: <438210.rc2404267328@nixpkgs.nixlore.dev>
In-Reply-To: <438210.patch.cee868ffe114@nixpkgs.nixlore.dev>
References: <438210@nixpkgs.nixlore.dev> <438210.patch.cee868ffe114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438210#discussion_r2404267328
X-GitHub-Login: h7x4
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

Could you add yourself as maintainer for these packages?
