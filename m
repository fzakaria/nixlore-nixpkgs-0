From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cagent: init at 1.19.0
Date: Thu, 22 Jan 2026 11:39:38 +0000
Message-ID: <479102.rc2716544653@nixpkgs.nixlore.dev>
In-Reply-To: <479102.patch.a2e247703853@nixpkgs.nixlore.dev>
References: <479102@nixpkgs.nixlore.dev> <479102.patch.a2e247703853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479102#discussion_r2716544653
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cagent/package.nix b/pkgs/by-name/ca/cagent/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    '';
> +    homepage = "https://github.com/docker/cagent";
> +    changelog = "${finalAttrs.meta.downloadPage}/tag/v${finalAttrs.version}";
> +    downloadPage = "${finalAttrs.meta.homepage}/releases";
> +    license = licenses.asl20;
> +    mainProgram = finalAttrs.pname;
> +    maintainers = with maintainers; [ MH0386 ];
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];

Not needed now when you build from source :).
