From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant-custom-components.openplantbook: ini at 1.3.2; home-assistant-custom-components.plant: init at 2026.2.1; home-assistant-custom-lovelace-modules.flower-card: init at 2026.2.0
Date: Fri, 13 Mar 2026 23:59:13 +0000
Message-ID: <498684.rc2934273628@nixpkgs.nixlore.dev>
In-Reply-To: <498684.patch.4e1046f1549f@nixpkgs.nixlore.dev>
References: <498684@nixpkgs.nixlore.dev> <498684.patch.4e1046f1549f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498684#discussion_r2934273628
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openplantbook-sdk/default.nix b/pkgs/development/python-modules/openplantbook-sdk/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  nativeBuildInputs = [
> +    numpy
> +    pandas
> +    pyyaml
> +    pytestCheckHook
> +  ];
> +
> +  pytestFlagsArray = [

```suggestion
  enabledTestPaths = [
```
