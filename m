From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulumi-terraform-bridge: init at 3.135.0
Date: Sat, 21 Mar 2026 15:30:09 +0000
Message-ID: <501970.c4103569166@nixpkgs.nixlore.dev>
In-Reply-To: <501970@nixpkgs.nixlore.dev>
References: <501970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501970#issuecomment-4103569166
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build currently fails with the following error:
> Building subPackage ./tools/pulumi-hcl-lint
>  main module (github.com/pulumi/pulumi-terraform-bridge/v3) does not contain package github.com/pulumi/pulumi-terraform-bridge/v3/tools/pulumi-hcl-lint

Unfortunately, I don't know that much about golang and its packaging, so I'd appreciate some help on this.

@tie @veehaitch, you may be interested in this, as this could enable autogenerating Pulumi provider packages from the already-packaged Terraform providers.
