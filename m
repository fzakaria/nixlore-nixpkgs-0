From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracey: init at 1.4.0
Date: Sun, 30 Aug 2026 19:03:22 +0000
Message-ID: <537897.rc3890257733@nixpkgs.nixlore.dev>
In-Reply-To: <537897.patch.9f6bde58823b@nixpkgs.nixlore.dev>
References: <537897@nixpkgs.nixlore.dev> <537897.patch.9f6bde58823b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537897#discussion_r3890257733
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracey/package.nix b/pkgs/by-name/tr/tracey/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "CLI, Web, LSP, and MCP toolkit to measure spec coverage in Rust codebases";
> +    homepage = "https://tracey.bearcove.eu/";

```suggestion
    homepage = "https://tracey.bearcove.eu/";
    downloadPage = "https://github.com/bearcove/tracey";
```
