From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpf-check: init at 3.11.1; redumper-gui: init at 1.2.0
Date: Mon, 16 Nov 2026 03:48:33 +0000
Message-ID: <588848.rc4581787135@nixpkgs.nixlore.dev>
In-Reply-To: <588848.patch.43ce94ad1918@nixpkgs.nixlore.dev>
References: <588848@nixpkgs.nixlore.dev> <588848.patch.43ce94ad1918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588848#discussion_r4581787135
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpf-check/package.nix b/pkgs/by-name/mp/mpf-check/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    "MPF.ExecutionContexts.Test/MPF.ExecutionContexts.Test.csproj"
> +    "MPF.Frontend.Test/MPF.Frontend.Test.csproj"
> +    "MPF.Processors.Test/MPF.Processors.Test.csproj"
> +  ];
> +
> +  versionCheckProgramArg = "version";
> +
> +  passthru.updateScript = nix-update-script { };

I think there's an existing pattern for running this in a way that updates the deps.json
