From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.exllamav2: init at 0.3.2; python3Packages.exllamav3: init at 0.0.20
Date: Tue, 20 Jan 2026 11:01:49 +0000
Message-ID: <481121.rc2707860056@nixpkgs.nixlore.dev>
In-Reply-To: <481121.patch.ffb1019f79c2@nixpkgs.nixlore.dev>
References: <481121@nixpkgs.nixlore.dev> <481121.patch.ffb1019f79c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481121#discussion_r2707860056
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/exllamav2/default.nix b/pkgs/development/python-modules/exllamav2/default.nix
> @@ -0,0 +1,106 @@
> +{
> +  fetchFromGitHub,
> +  lib,
> +  cudaSupport ? torch.cudaSupport,

if this package doesn't work without cuda, why use args? just use `torch.cudaSupport`
