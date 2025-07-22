From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppman: init at 0.5.9
Date: Tue, 22 Jul 2025 14:50:11 +0000
Message-ID: <426830.rc2222802067@nixpkgs.nixlore.dev>
In-Reply-To: <426830.rc2219913427@nixpkgs.nixlore.dev>
References: <426830@nixpkgs.nixlore.dev> <426830.rc2219913427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426830#discussion_r2222802067
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppman/package.nix b/pkgs/by-name/cp/cppman/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  # cppman pins all dependency versions via requirements.txt as install_requires, causing this check to fail.
> +  dontCheckRuntimeDeps = true;
> +
> +  pythonImportsCheck = [
> +    "cppman"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };

Makes sense.
