From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-substrate-interface: init at 2.0.4
Date: Sat, 23 May 2026 22:08:35 +0000
Message-ID: <514648.rc3293546201@nixpkgs.nixlore.dev>
In-Reply-To: <514648.patch.049b6635a731@nixpkgs.nixlore.dev>
References: <514648@nixpkgs.nixlore.dev> <514648.patch.049b6635a731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514648#discussion_r3293546201
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/async-substrate-interface/default.nix b/pkgs/development/python-modules/async-substrate-interface/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  pythonImportsCheck = [ "async_substrate_interface" ];
> +
> +  meta = {
> +    description = "Modernised py-substrate-interface and associated utils";
> +    longDescription = "This project provides an asynchronous interface for interacting with Substrate-based blockchains. It is based on the py-substrate-interface project.";
> +    homepage = "https://github.com/latent-to/async-substrate-interface";
> +    changelog = "https://github.com/latent-to/async-substrate-interface/releases/tag/${finalAttrs.src.tag}";

```suggestion
    changelog = "https://github.com/latent-to/async-substrate-interface/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```

(optional) The `CHANGELOG.md` provides a lot more context than just a single GitHub tag, especially when the difference is more than one version.
