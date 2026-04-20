From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdudaemon: init at 1.1.1
Date: Mon, 20 Apr 2026 13:36:32 +0000
Message-ID: <499230.rc3111032931@nixpkgs.nixlore.dev>
In-Reply-To: <499230.rc3105928328@nixpkgs.nixlore.dev>
References: <499230@nixpkgs.nixlore.dev> <499230.rc3105928328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499230#discussion_r3111032931
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdudaemon/package.nix b/pkgs/by-name/pd/pdudaemon/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +      emantor
> +    ];
> +    mainProgram = "pdudaemon";
> +  };
> +
> +  passthru.tests = {
> +    functionality-in-module = nixosTests.pdudaemon;
> +  };

resolved in e6aab575a608d139087b3971be1f6c4bc12c038a
