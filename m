From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ibind: init at 0.1.22
Date: Sat, 07 Mar 2026 12:02:01 +0000
Message-ID: <492576.rc2899585026@nixpkgs.nixlore.dev>
In-Reply-To: <492576.patch.017e3f6b38ca@nixpkgs.nixlore.dev>
References: <492576@nixpkgs.nixlore.dev> <492576.patch.017e3f6b38ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492576#discussion_r2899585026
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibind/default.nix b/pkgs/development/python-modules/ibind/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  '';
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "ibind" ];
> +
> +  meta = {
> +    description = "IBind is a REST and WebSocket client library for Interactive Brokers Client Portal Web API";
> +    homepage = "https://github.com/Voyz/ibind";

```suggestion
    homepage = "https://github.com/Voyz/ibind";
    changelog = "'https://github.com/Voyz/ibind/releases/tag/${finalAttrs.src.tag}"
```
They have a little list of changes for each release, better than nothing.
