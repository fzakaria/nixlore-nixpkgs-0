From: "stacksparrow4" <stacksparrow4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jwt_tool: init at 2.3.0
Date: Mon, 23 Mar 2026 09:16:41 +0000
Message-ID: <502043.rc2973778156@nixpkgs.nixlore.dev>
In-Reply-To: <502043.rc2973215106@nixpkgs.nixlore.dev>
References: <502043@nixpkgs.nixlore.dev> <502043.rc2973215106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502043#discussion_r2973778156
X-GitHub-Login: stacksparrow4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cprint/default.nix b/pkgs/development/python-modules/cprint/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +}:
> +
> +buildPythonPackage {
> +  pname = "cprint";
> +  version = "1.2.2";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {

What should be done in this case? (Sorry if the answer is obvious - I am new to Nixpkgs and am unsure where to find this information)
