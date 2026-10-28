From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] rustplatform.cargoSetupHook: force common system libs
Date: Wed, 28 Oct 2026 15:22:22 +0000
Message-ID: <537108.c6473022147@nixpkgs.nixlore.dev>
In-Reply-To: <537108@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108#issuecomment-6473022147
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to this, i fear we may see some symbol collisions between tls libs, e.g. aws-lc and openssl. `forgejo-cli` dropped their aws-lc dependency in https://codeberg.org/forgejo-contrib/forgejo-cli/pulls/743, which did not yet make it to a release. However, some of these packages are slightly less obvious if the libraries are loaded into the processes via other dependencies, we'll need to keep an eye on that.
