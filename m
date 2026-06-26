From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services: add some generalization options
Date: Fri, 26 Jun 2026 14:27:03 +0000
Message-ID: <535695.rc3482019285@nixpkgs.nixlore.dev>
In-Reply-To: <535695.patch.aae4936e0734@nixpkgs.nixlore.dev>
References: <535695@nixpkgs.nixlore.dev> <535695.patch.aae4936e0734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535695#discussion_r3482019285
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -49,6 +50,54 @@ in
> [...]
> +
> +      runtimeDirectory = mkOption {
> +        type = types.nullOr types.str;
> +        description = ''
> +          Sets runtime directory of the current process.
> +        '';
> +      };
> +      runtimePermission = mkOption {

```suggestion
      runtimeDirectoryPermission = mkOption {
```
