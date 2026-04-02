From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surge-downloader: init at 0.7.5
Date: Thu, 02 Apr 2026 10:40:06 +0000
Message-ID: <505892.rc3027273983@nixpkgs.nixlore.dev>
In-Reply-To: <505892.patch.1fce24e4051b@nixpkgs.nixlore.dev>
References: <505892@nixpkgs.nixlore.dev> <505892.patch.1fce24e4051b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505892#discussion_r3027273983
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-downloader/package.nix b/pkgs/by-name/su/surge-downloader/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "surge";
> +  version = "v0.7.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "surge-downloader";
> +    repo = "surge";
> +    tag = finalAttrs.version;

```suggestion
    tag = "v${finalAttrs.version}";
```
