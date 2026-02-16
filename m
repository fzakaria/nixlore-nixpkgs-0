From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-mgmt-resource-{deployments,deploymentscripts,deploymentstacks,templatespecs}: fix deleting leaf module `__init__.py`
Date: Mon, 16 Feb 2026 07:38:48 +0000
Message-ID: <490296.c3906900684@nixpkgs.nixlore.dev>
In-Reply-To: <490296@nixpkgs.nixlore.dev>
References: <490296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490296#issuecomment-3906900684
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, the change itself looks good to me.

Could you please check out the [commit title conventions](https://github.com/NixOS/nixpkgs/tree/master/pkgs#commit-conventions) and update accordingly? It's important the commits are prefixed with the packages that are updated (for CI).

I was hoping this change would allow us to get rid of this hack, but it doesn't seem to be the case:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/az/azure-cli/package.nix#L220-L226
