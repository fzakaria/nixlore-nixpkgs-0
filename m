From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_prometheus:_Move_assets_to_npmBuildPackage;_3.8?= =?utf-8?q?.0_=E2=86=92_3.8.1?=
Date: Wed, 17 Dec 2025 04:48:55 +0000
Message-ID: <454900.rc2625585746@nixpkgs.nixlore.dev>
In-Reply-To: <454900.patch.0d17bb6789c8@nixpkgs.nixlore.dev>
References: <454900@nixpkgs.nixlore.dev> <454900.patch.0d17bb6789c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454900#discussion_r2625585746
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus/package.nix b/pkgs/by-name/pr/prometheus/package.nix
> @@ -30,33 +29,67 @@
> [...]
> +      # Disable old React app as it depends on deprecated create-react-apps
> +      # script
> +      ./disable-react-app.diff
> +    ];
> +
> +    doCheck = true;
> +    checkPhase = ''
> +      runHook preCheck

```suggestion
      runHook preCheck
      
```
