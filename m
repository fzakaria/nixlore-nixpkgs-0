From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Wed, 23 Sep 2026 17:54:52 +0000
Message-ID: <564353.rc4085585837@nixpkgs.nixlore.dev>
In-Reply-To: <564353.rc4082522341@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev> <564353.rc4082522341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#discussion_r4085585837
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpx2-pytest/default.nix b/pkgs/development/python-modules/httpx2-pytest/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pythonImportsCheck = [
> +    "pytest_httpx2"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "`pytest-httpx` fork for httpx2.";

Done.
