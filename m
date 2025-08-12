From: "bdim404" <bdim404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gamdl: init at 3.8.4
Date: Tue, 12 Aug 2025 02:31:07 +0000
Message-ID: <432872.rc2268425960@nixpkgs.nixlore.dev>
In-Reply-To: <432872.rc2268047696@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev> <432872.rc2268047696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872#discussion_r2268425960
X-GitHub-Login: bdim404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamdl/package.nix b/pkgs/by-name/ga/gamdl/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +    meta = with lib; {
> +      description = "Protocol, Buffers";
> +      homepage = "https://github.com/protocolbuffers/protobuf";
> +      license = licenses.bsd3;
> +    };
> +  };
> +
> +  pymp4 = buildPypiPkg {

Can I submit definitions for other packages in this PR?
