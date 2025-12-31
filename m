From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: fix build by pinning nodejs to v22
Date: Wed, 31 Dec 2025 00:14:31 +0000
Message-ID: <475393.c3700903145@nixpkgs.nixlore.dev>
In-Reply-To: <475393@nixpkgs.nixlore.dev>
References: <475393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475393#issuecomment-3700903145
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > looks like x86_64-darwin has been broken for a while https://hydra.nixos.org/job/nixpkgs/unstable/gemini-cli-bin.x86_64-darwin
> 
> @kirillrdy Yes, please explain further the build issue Node is causing, as I haven't found it.

recent staging-next merge switched node version to 24, fetchNpmDeps fails to resolve dependencies, this hasn't reached unstable yet.

pinning nodejs to 22 is a temp stop gap solution until we find a better one
