From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentelemetry-semantic-conventions-ai: init at 0.4.15
Date: Mon, 25 May 2026 00:31:47 +0000
Message-ID: <498051.rc3295591751@nixpkgs.nixlore.dev>
In-Reply-To: <498051.patch.e708eaa2be39@nixpkgs.nixlore.dev>
References: <498051@nixpkgs.nixlore.dev> <498051.patch.e708eaa2be39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498051#discussion_r3295591751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-semantic-conventions-ai/default.nix b/pkgs/development/python-modules/opentelemetry-semantic-conventions-ai/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  version = "0.4.15";
> +in
> +buildPythonPackage {
> +  pname = "opentelemetry-semantic-conventions-ai";
> +  inherit version;
> +  pyproject = true;
> +
> +  src = fetchPypi {

We could run those tests here https://github.com/traceloop/openllmetry/tree/main/packages/opentelemetry-semantic-conventions-ai/tests but than we would need to fetch two sources as upstream is not tagging those package releases as git tags.
