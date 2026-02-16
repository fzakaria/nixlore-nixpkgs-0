From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-mgmt-resource-{deployments,deploymentscripts,deploymentstacks,templatespecs}: fix deleting leaf module `__init__.py`
Date: Mon, 16 Feb 2026 10:48:46 +0000
Message-ID: <490296.c3907762435@nixpkgs.nixlore.dev>
In-Reply-To: <490296@nixpkgs.nixlore.dev>
References: <490296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490296#issuecomment-3907762435
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is ok?

Yes, but you could use the shell expansion syntax to minimize it a little:

`azure-mgmt-resource-{deployments,deploymentscripts,deploymentstacks,templatespecs}: ...`

Or just split into 4 commits, which is also fine.
