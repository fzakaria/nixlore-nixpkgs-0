From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jai-jail: init at 0.3
Date: Mon, 30 Mar 2026 07:16:12 +0000
Message-ID: <504873.rc3007983392@nixpkgs.nixlore.dev>
In-Reply-To: <504873.rc3007974930@nixpkgs.nixlore.dev>
References: <504873@nixpkgs.nixlore.dev> <504873.rc3007974930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504873#discussion_r3007983392
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jai-jail/package.nix b/pkgs/by-name/ja/jai-jail/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    mkdir -p $out/lib/sysusers.d
> +    cat > $out/lib/sysusers.d/jai.conf <<EOF
> +    u! ${jaiUser} - "JAI sandbox untrusted user"
> +    EOF
> +  '';
> +
> +  meta = {
> +    description = "A lightweight jail for AI CLIs";

Description should not start with the definite or an indefinite article as mentioned [here](https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes).
