From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-mgmt-resource-{deployments,deploymentscripts,deploymentstacks,templatespecs}: fix deleting leaf module `__init__.py`
Date: Tue, 17 Feb 2026 08:40:51 +0000
Message-ID: <490296.c3913102960@nixpkgs.nixlore.dev>
In-Reply-To: <490296@nixpkgs.nixlore.dev>
References: <490296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490296#issuecomment-3913102960
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry, missed that it should be also prefixed with `python3Packages`:

`python3Packages.azure-mgmt-resource-{deployments,deploymentscripts,deploymentstacks,templatespecs}: ...`

You can check the CI runs, the one with the green NixOS logo will build the packages based on the prefix. Fixed it. :)
