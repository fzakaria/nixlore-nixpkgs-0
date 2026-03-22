From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uploadserver: init at 6.0.1
Date: Sun, 22 Mar 2026 01:56:34 +0000
Message-ID: <502032.rc2970665177@nixpkgs.nixlore.dev>
In-Reply-To: <502032.patch.9c87c36a4995@nixpkgs.nixlore.dev>
References: <502032@nixpkgs.nixlore.dev> <502032.patch.9c87c36a4995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502032#discussion_r2970665177
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uploadserver/default.nix b/pkgs/development/python-modules/uploadserver/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  pythonImportsCheck = [ "uploadserver" ];
> +
> +  meta = {
> +    description = "Python's http.server extended to include a file upload page";
> +    homepage = "https://github.com/Densaugeo/uploadserver";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

Add yourself.
