From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asyncapi: init at 6.0.0
Date: Sat, 28 Feb 2026 20:02:51 +0000
Message-ID: <495016.rc2867835425@nixpkgs.nixlore.dev>
In-Reply-To: <495016.patch.03928e46f428@nixpkgs.nixlore.dev>
References: <495016@nixpkgs.nixlore.dev> <495016.patch.03928e46f428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495016#discussion_r2867835425
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asyncapi/package.nix b/pkgs/by-name/as/asyncapi/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +        "fs.mkdirSync(logDir, { recursive: true })"
> +  '';
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  meta = {
> +    description = "CLI to work with your AsyncAPI files. You can validate them and in the future use a generator and even bootstrap a new file.";

```suggestion
    description = "CLI to work with your AsyncAPI files. You can validate them and in the future use a generator and even bootstrap a new file";
```
