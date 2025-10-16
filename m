From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dislocker: 0.7.3 -> 0.7.3-unstable-2025-09-07
Date: Thu, 16 Oct 2025 08:27:20 +0000
Message-ID: <451778.rc2435033592@nixpkgs.nixlore.dev>
In-Reply-To: <451778.patch.ca4788621e32@nixpkgs.nixlore.dev>
References: <451778@nixpkgs.nixlore.dev> <451778.patch.ca4788621e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451778#discussion_r2435033592
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dislocker/package.nix b/pkgs/by-name/di/dislocker/package.nix
> @@ -5,58 +5,40 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "Aorimn";
>      repo = "dislocker";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-U8BD3kE1CH+Mjh/7SlXG9gKY6/LyF9+ER5C3soNGZqo=";
> +    rev = "4ff070f0ea9e56948ab316fb76b91f54dd6727aa";
> +    sha256 = "sha256-hrIt5D9YjBWs0Q9chWGQM2bo1SZ7qLCd898zFHWWcqA=";

```suggestion
    hash = "sha256-hrIt5D9YjBWs0Q9chWGQM2bo1SZ7qLCd898zFHWWcqA=";
```
