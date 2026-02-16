From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bigsay: init at 0.1.0
Date: Mon, 16 Feb 2026 07:48:13 +0000
Message-ID: <490567.rc2811069826@nixpkgs.nixlore.dev>
In-Reply-To: <490567.patch.55c00be4fc7c@nixpkgs.nixlore.dev>
References: <490567@nixpkgs.nixlore.dev> <490567.patch.55c00be4fc7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490567#discussion_r2811069826
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bigsay/package.nix b/pkgs/by-name/bi/bigsay/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "bigsay";
> +  version = "0.1.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "sadneo";
> +    repo = "bigsay";
> +    rev = "v${version}";

```diff
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
```
