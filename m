From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beans: init at 0.4.0
Date: Sun, 08 Feb 2026 23:14:15 +0000
Message-ID: <481702.rc2780025631@nixpkgs.nixlore.dev>
In-Reply-To: <481702.patch.d62cb84da720@nixpkgs.nixlore.dev>
References: <481702@nixpkgs.nixlore.dev> <481702.patch.d62cb84da720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481702#discussion_r2780025631
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beans/package.nix b/pkgs/by-name/be/beans/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "version";
> +
> +  meta = {
> +    description = "Issue tracker for you, your team, and your coding agents";
> +    homepage = "https://github.com/hmans/beans";

```suggestion
    homepage = "https://github.com/hmans/beans";
    changelog = "https://github.com/hmans/beans/releases/tag/${finalAttrs.src.tag}";
```
