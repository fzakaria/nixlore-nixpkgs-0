From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfsprogs-plus: init at 1.0.0
Date: Sat, 06 Dec 2025 22:57:55 +0000
Message-ID: <468548.rc2595643954@nixpkgs.nixlore.dev>
In-Reply-To: <468548.patch.4c6b7bd1ed70@nixpkgs.nixlore.dev>
References: <468548@nixpkgs.nixlore.dev> <468548.patch.4c6b7bd1ed70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468548#discussion_r2595643954
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntfsprogs-plus/package.nix b/pkgs/by-name/nt/ntfsprogs-plus/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenv.mkDerivation (final: {
> +  pname = "ntfsprogs-plus";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ntfsprogs-plus";
> +    repo = "ntfsprogs-plus";
> +    tag = final.version;

```suggestion
    tag = finalAttrs.version;
```
