From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cagent: init at 1.19.0
Date: Tue, 20 Jan 2026 20:29:06 +0000
Message-ID: <479102.rc2709965643@nixpkgs.nixlore.dev>
In-Reply-To: <479102.rc2706541960@nixpkgs.nixlore.dev>
References: <479102@nixpkgs.nixlore.dev> <479102.rc2706541960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479102#discussion_r2709965643
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cagent/package.nix b/pkgs/by-name/ca/cagent/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "version";
> +
> +  passthru = {
> +    sources = {
> +      "x86_64-linux" = fetchurl {
> +        url = "https://github.com/docker/cagent/releases/download/v${finalAttrs.version}/cagent-linux-amd64";

> It was for simplicity, but if it is recommended to build from source, I will.

Yes, it is strongly recommended.
