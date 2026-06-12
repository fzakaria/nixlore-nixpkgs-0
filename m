From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] run0-sudo-shim: init at 1.3.1
Date: Fri, 12 Jun 2026 15:25:08 +0000
Message-ID: <531037.rc3404423974@nixpkgs.nixlore.dev>
In-Reply-To: <531037.patch.0f33c86ea293@nixpkgs.nixlore.dev>
References: <531037@nixpkgs.nixlore.dev> <531037.patch.0f33c86ea293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531037#discussion_r3404423974
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/run0-sudo-shim/package.nix b/pkgs/by-name/ru/run0-sudo-shim/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Shim for the sudo command that utilizes run0";
> +    changelog = "https://github.com/LordGrimmauld/run0-sudo-shim/releases/tag/${finalAttrs.version}";
> +    mainProgram = "sudo";
> +    license = lib.licenses.bsd3ClauseTso;

```suggestion
    license = lib.licenses.bsd3Clause;
```

BSD 3 TSO: https://github.com/spdx/license-list-data/blob/main/text/BSD-3-Clause-Tso.txt
> 3. The name of the author may not be used


BSD 3: https://github.com/spdx/license-list-data/blob/main/text/BSD-3-Clause.txt
> 3. Neither the name of the copyright holder nor the names of its contributors

"classic" bsd 3 is what i picked. It is the spdx id in cargo toml and source files, as well as the license text in the license file
