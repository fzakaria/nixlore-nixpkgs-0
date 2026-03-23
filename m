From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jwt_tool: init at 2.3.0
Date: Mon, 23 Mar 2026 06:50:46 +0000
Message-ID: <502043.rc2973194693@nixpkgs.nixlore.dev>
In-Reply-To: <502043.patch.500d95ecc298@nixpkgs.nixlore.dev>
References: <502043@nixpkgs.nixlore.dev> <502043.patch.500d95ecc298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502043#discussion_r2973194693
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jw/jwt_tool/package.nix b/pkgs/by-name/jw/jwt_tool/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ticarpi";
> +    repo = "jwt_tool";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-hro7Big55b26BW3hyr8pE7f8vq/ley+M4Yiuk9SJObg=";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [

```suggestion
  propagatedBuildInputs = with python3Packages; [
```
