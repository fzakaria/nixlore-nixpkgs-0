From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_wizard-engine:_init_at_25=CE=B2.2881?=
Date: Sun, 23 Nov 2025 03:52:38 +0000
Message-ID: <443895.rc2553752571@nixpkgs.nixlore.dev>
In-Reply-To: <443895.patch.2f6a721180a4@nixpkgs.nixlore.dev>
References: <443895@nixpkgs.nixlore.dev> <443895.patch.2f6a721180a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443895#discussion_r2553752571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virgil3/package.nix b/pkgs/by-name/vi/virgil3/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    owner = "titzer";
> +    repo = "virgil";
> +    rev = "0c28b4ed11d205cfc366673da6338ebd7518a11b";
> +    hash = "sha256-79GzGqiPprCwrJINLmN0dG2qMUXZXqawWsMPT7fR96M=";
> +  };
> +
> +  postPatch = ''
> +    patchShebangs .

same as below
