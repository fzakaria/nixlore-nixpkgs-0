From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] huggingface-cli: init at 1.16.0
Date: Wed, 17 Jun 2026 20:12:39 +0000
Message-ID: <530434.rc3431151886@nixpkgs.nixlore.dev>
In-Reply-To: <530434.patch.e5828ea0b41b@nixpkgs.nixlore.dev>
References: <530434@nixpkgs.nixlore.dev> <530434.patch.e5828ea0b41b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530434#discussion_r3431151886
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/huggingface-cli/package.nix b/pkgs/by-name/hu/huggingface-cli/package.nix
> @@ -0,0 +1,5 @@
> +{ python3Packages }:
> +
> +(python3Packages.toPythonApplication python3Packages.huggingface-hub).overrideAttrs {

```suggestion
let 
  inherit python3Packages) toPythonApplication huggingface-hub;
in
(toPythonApplication huggingface-hub).overrideAttrs {
```
