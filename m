From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: update packages
Date: Wed, 01 Apr 2026 10:48:45 +0000
Message-ID: <505249.rc3021296800@nixpkgs.nixlore.dev>
In-Reply-To: <505249.patch.458e20466d22@nixpkgs.nixlore.dev>
References: <505249@nixpkgs.nixlore.dev> <505249.patch.458e20466d22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505249#discussion_r3021296800
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/1_33/versions.nix b/pkgs/applications/networking/cluster/k3s/1_33/versions.nix
> @@ -1,21 +1,21 @@
> [...]
> -  containerdVersion = "2.1.5-k3s1.33";
> -  containerdSha256 = "15iw6px3710rlsx7j933i07qd4a2r7caagfjbhhfcp33m9k19v7h";
> -  containerdPackage = "github.com/k3s-io/containerd/v2";
> +  k3sCNIVersion = "1.9.1-k3s1";
> +  k3sCNISha256 = "1ggaz0p1c2k94car9d89a05smz3zx32sxn197b1l5kmjcnzdwadh";
> +  containerdVersion = "2.2.2-k3s1";
> +  containerdSha256 = "0lqyv4ps1nyjm8fi7znk3r2z3j4ida2h9x1nkzb7c72lz96q1jzs";
> +  containerdPackage = "github.com/brandond/containerd/v2";

Shouldn't this still be `github.com/k3s-io/containerd/v2`? The `brandond` repo has tags per-release (e.g. https://github.com/brandond/containerd/tree/v2.2.2-k3s1.34), while `k3s-io` has `v2.2.2-k3s1`: https://github.com/k3s-io/containerd/tree/v2.2.2-k3s1
