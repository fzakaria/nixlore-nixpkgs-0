From: "AgentElement" <AgentElement@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jai-jail: init at 0.3
Date: Fri, 05 Jun 2026 20:53:08 +0000
Message-ID: <504873.rc3365329898@nixpkgs.nixlore.dev>
In-Reply-To: <504873.rc3364855539@nixpkgs.nixlore.dev>
References: <504873@nixpkgs.nixlore.dev> <504873.rc3364855539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504873#discussion_r3365329898
X-GitHub-Login: AgentElement
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jai-jail/package.nix b/pkgs/by-name/ja/jai-jail/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pkg-config,
> +  pandoc,
> +  util-linux,
> +  acl,
> +}:
> +
> +gcc15Stdenv.mkDerivation (finalAttrs: {
> +  pname = "jai";

Fixed, thanks
