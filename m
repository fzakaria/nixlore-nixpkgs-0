From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkPhaseThreadLimitHook: rename from openmpCheckPhaseHook, set more thread env vars
Date: Thu, 09 Jul 2026 22:13:45 +0000
Message-ID: <539853.rc3555145256@nixpkgs.nixlore.dev>
In-Reply-To: <539853.patch.b96ed4d6020e@nixpkgs.nixlore.dev>
References: <539853@nixpkgs.nixlore.dev> <539853.patch.b96ed4d6020e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539853#discussion_r3555145256
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numexpr/default.nix b/pkgs/development/python-modules/numexpr/default.nix
> @@ -31,6 +36,10 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> +  propagatedNativeBuildInputs = [
> +    checkPhaseThreadLimitHook

You get the idea.
