From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gamdl: init at 3.8.4
Date: Thu, 30 Jul 2026 12:26:03 +0000
Message-ID: <432872.rc3682621065@nixpkgs.nixlore.dev>
In-Reply-To: <432872.patch.3465d8deba59@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev> <432872.patch.3465d8deba59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872#discussion_r3682621065
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymp4/default.nix b/pkgs/development/python-modules/pymp4/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "pymp4" ];
> +
> +  meta = {
> +    description = "Python library for parsing and manipulating MP4 files";
> +    homepage = "https://github.com/beardypig/pymp4";
> +    license = lib.licenses.asl20;

The package metadata `homepage` points to `beardypig/pymp4`, but the source is fetched from `devine-dl/pymp4`. This mismatch makes it harder to find the actual upstream/fork corresponding to the packaged code and can confuse future updates.
