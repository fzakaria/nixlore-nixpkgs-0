From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.muon-optimizer: init at 0.1.0
Date: Tue, 30 Jun 2026 19:11:41 +0000
Message-ID: <533233.rc3501239157@nixpkgs.nixlore.dev>
In-Reply-To: <533233.patch.2344c1760ce4@nixpkgs.nixlore.dev>
References: <533233@nixpkgs.nixlore.dev> <533233.patch.2344c1760ce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533233#discussion_r3501239157
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/muon-optimizer/default.nix b/pkgs/development/python-modules/muon-optimizer/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  dependencies = [
> +    torch
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Muon opimizer";

```suggestion
    description = "Optimizer for the hidden layers of neural networks";
```
LGTM otherwise.
