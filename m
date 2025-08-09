From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sylkserver: init at 6.5.0
Date: Sat, 09 Aug 2025 17:55:24 +0000
Message-ID: <431317.rc2264889122@nixpkgs.nixlore.dev>
In-Reply-To: <431317.rc2264007205@nixpkgs.nixlore.dev>
References: <431317@nixpkgs.nixlore.dev> <431317.rc2264007205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431317#discussion_r2264889122
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sylkserver/package.nix b/pkgs/by-name/sy/sylkserver/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "sylk" ];
> +
> +  # no upstream tests exist
> +
> +  nativeCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${placeholder "out"}/bin/sylk-server";

I can't find any instance of this pattern through grepping. I think placeholder is fine as its used widely throughout nixpkgs.
