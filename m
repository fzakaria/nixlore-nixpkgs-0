From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.aws-neuronx: init at 2.31.7.0
Date: Mon, 23 Nov 2026 19:58:59 +0000
Message-ID: <586154.rc4671228075@nixpkgs.nixlore.dev>
In-Reply-To: <586154.patch.3d2fc3a03de8@nixpkgs.nixlore.dev>
References: <586154@nixpkgs.nixlore.dev> <586154.patch.3d2fc3a03de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586154#discussion_r4671228075
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/aws-neuronx/default.nix b/pkgs/os-specific/linux/aws-neuronx/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  meta = {
> +    description = "Kernel driver supporting AWS Neuron SDK (Inferentia/Trainium)";
> +    homepage = "https://github.com/aws-neuron/aws-neuron-driver";
> +    license = lib.licenses.gpl2Only;
> +    maintainers = with lib.maintainers; [
> +      ethancedwards8
> +    ];

nit :: if we are counting this package as cuda related we should also add the cuda team so that we get auto tagged in future PRs
