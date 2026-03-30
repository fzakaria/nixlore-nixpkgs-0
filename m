From: "AgentElement" <AgentElement@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jai-jail: init at 0.3
Date: Mon, 30 Mar 2026 08:09:36 +0000
Message-ID: <504873.rc3008217683@nixpkgs.nixlore.dev>
In-Reply-To: <504873.rc3007974930@nixpkgs.nixlore.dev>
References: <504873@nixpkgs.nixlore.dev> <504873.rc3007974930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504873#discussion_r3008217683
X-GitHub-Login: AgentElement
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

Thanks, I missed this in the contributing file.
