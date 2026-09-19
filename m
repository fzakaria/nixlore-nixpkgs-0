From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evebox: 0.18.2 -> 0.28.0; bundle web UI
Date: Sat, 19 Sep 2026 12:04:49 +0000
Message-ID: <564817.rc4053127403@nixpkgs.nixlore.dev>
In-Reply-To: <564817.patch.5808f7e872de@nixpkgs.nixlore.dev>
References: <564817@nixpkgs.nixlore.dev> <564817.patch.5808f7e872de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564817#discussion_r4053127403
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evebox/package.nix b/pkgs/by-name/ev/evebox/package.nix
> @@ -1,29 +1,90 @@
> [...]
> +
> +    nativeInstallCheckInputs = [ versionCheckHook ];
> +    doInstallCheck = true;
> +
> +    meta = {
> +      description = "Web Based Event Viewer (GUI) for Suricata EVE Events in Elastic Search";
> +      homepage = "https://evebox.org/";
> +      changelog = "https://github.com/jasonish/evebox/releases/tag/${finalAttrs.src.rev}";

```suggestion
      changelog = "https://github.com/jasonish/evebox/releases/tag/${finalAttrs.src.tag}";
```
