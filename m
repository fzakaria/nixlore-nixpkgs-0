From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bum: init at 2.3
Date: Thu, 23 Jul 2026 20:56:45 +0000
Message-ID: <504310.rc3641342201@nixpkgs.nixlore.dev>
In-Reply-To: <504310.patch.74f1982916b4@nixpkgs.nixlore.dev>
References: <504310@nixpkgs.nixlore.dev> <504310.patch.74f1982916b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504310#discussion_r3641342201
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bum/package.nix b/pkgs/by-name/bu/bum/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "2.2";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "waterkip";
> +    repo = "bum";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-iqfj1jYgqK/OpWjyovS+amisvKeGB5dVf1l1ous2/lQ=";

```suggestion
    hash = "sha256-/leDpCoZFNxFWCYUJ+Hy+l5EVs8Pxf57kRm7dkcxopc=";
```
