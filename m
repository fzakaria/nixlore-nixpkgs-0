From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS AMIs: send whole host public keys
Date: Thu, 13 Nov 2025 11:40:51 +0000
Message-ID: <442408.rc2523136628@nixpkgs.nixlore.dev>
In-Reply-To: <442408.patch.814676357432@nixpkgs.nixlore.dev>
References: <442408@nixpkgs.nixlore.dev> <442408.patch.814676357432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442408#discussion_r2523136628
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
> @@ -0,0 +1,266 @@
> [...]
> +    import os
> +    import re
> +    import subprocess
> +    import tempfile
> +
> +    # Instance Metadata Service
> +    # FIXME: Support IMDSv2
> +    #        - Consider https://github.com/aws/amazon-ec2-metadata-mock, or

Can't because of https://github.com/aws/amazon-ec2-metadata-mock/issues/234 unfortunately
