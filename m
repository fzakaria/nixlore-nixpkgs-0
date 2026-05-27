From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-image: add amazonImage.registerImage options
Date: Wed, 27 May 2026 10:13:00 +0000
Message-ID: <510909.rc3310126627@nixpkgs.nixlore.dev>
In-Reply-To: <510909.patch.f3dc7f771b46@nixpkgs.nixlore.dev>
References: <510909@nixpkgs.nixlore.dev> <510909.patch.f3dc7f771b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510909#discussion_r3310126627
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
> @@ -66,9 +74,95 @@ in
> [...]
> +                };
> +                default = { };
> +                description = "The EBS block device parameters.";
> +              };
> +            };
> +          }
> +        );
> +        default = [ { } ];

Lets default this to a single entry with `/dev/xvda` ?
