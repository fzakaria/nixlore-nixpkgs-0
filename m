From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashd: init at v0.2.3
Date: Thu, 13 Aug 2026 17:35:14 +0000
Message-ID: <552110.rc3777661918@nixpkgs.nixlore.dev>
In-Reply-To: <552110.patch.7ed772560b13@nixpkgs.nixlore.dev>
References: <552110@nixpkgs.nixlore.dev> <552110.patch.7ed772560b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552110#discussion_r3777661918
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bashd/package.nix b/pkgs/by-name/ba/bashd/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "bashd";
> +  version = "0.2.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "matkrin";
> +    repo = "bashd";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
Since there is a tag, we might as well use it.
