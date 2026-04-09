From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: update packages
Date: Thu, 09 Apr 2026 09:33:11 +0000
Message-ID: <505249.rc3056832274@nixpkgs.nixlore.dev>
In-Reply-To: <505249.rc3021296800@nixpkgs.nixlore.dev>
References: <505249@nixpkgs.nixlore.dev> <505249.rc3021296800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505249#discussion_r3056832274
X-GitHub-Login: rorosen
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

Also a very good catch, I didn't notice this. This explains why the release pages show non-existent tags. The releases of [1.33](https://github.com/k3s-io/k3s/blob/52978a7f01d46758c472a6f528dcc255c0797578/go.mod#L11) and [1.34](https://github.com/k3s-io/k3s/blob/234e61326ca4e005522be1e69645c1ca5754121f/go.mod#L11) point to `brandond/containerd`.
