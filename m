From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] famly-fetch: init at 0.3.0
Date: Sat, 18 Oct 2025 09:18:05 +0000
Message-ID: <452904.rc2441886526@nixpkgs.nixlore.dev>
In-Reply-To: <452904.patch.c33b13959bea@nixpkgs.nixlore.dev>
References: <452904@nixpkgs.nixlore.dev> <452904.patch.c33b13959bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452904#discussion_r2441886526
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/famly-fetch/package.nix b/pkgs/by-name/fa/famly-fetch/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "0.3.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "jacobbunk";
> +    repo = "famly-fetch";
> +    tag = "v${version}";
> +    hash = "sha256-AVm8+8Ab82Y4CI7d2Bs0UK8bOKDEMUlmk4cITCH0VRg=";

hash mismatch (https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/18594660421/job/53017711668#step:6:368)
```suggestion
    hash = "sha256-Ua2g+YGzMHfMGZrOSKzeqdT/ppanZZWJHjrRxfwVDmE=";
```
