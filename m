From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] async-autotiling: init at 0.1.0
Date: Thu, 23 Oct 2025 08:31:06 +0000
Message-ID: <454816.rc2454342196@nixpkgs.nixlore.dev>
In-Reply-To: <454816.patch.dc08ddd2243f@nixpkgs.nixlore.dev>
References: <454816@nixpkgs.nixlore.dev> <454816.patch.dc08ddd2243f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454816#discussion_r2454342196
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/async-autotiling/package.nix b/pkgs/by-name/as/async-autotiling/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "async-autotiling";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Ruixi-rebirth";
> +    repo = "async-autotiling";
> +    rev = "v${version}";
> +    sha256 = "sha256-iBV1IA/UE96RTfekWtfpMTVUGQlCDMqzpIGTpGEoJ+8=";

```suggestion
    hash = "sha256-iBV1IA/UE96RTfekWtfpMTVUGQlCDMqzpIGTpGEoJ+8=";
```
