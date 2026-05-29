From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Fri, 29 May 2026 12:54:59 +0000
Message-ID: <498040.rc3324443150@nixpkgs.nixlore.dev>
In-Reply-To: <498040.rc3311484317@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev> <498040.rc3311484317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#discussion_r3324443150
X-GitHub-Login: CertainLach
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

Rebased on staging, opentelemetry is no longer included in this PR.
