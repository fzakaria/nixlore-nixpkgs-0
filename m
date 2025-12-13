From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: node_exporter: 1.10.2 fails to build due to wrong patch
Date: Sat, 13 Dec 2025 15:16:38 +0000
Message-ID: <464089.c3649530303@nixpkgs.nixlore.dev>
In-Reply-To: <464089@nixpkgs.nixlore.dev>
References: <464089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464089#issuecomment-3649530303
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was successfully built on Hydra a day after you filed this: https://hydra.nixos.org/job/nixos/unstable/nixpkgs.prometheus-node-exporter.x86_64-linux

Are you sure that this patch isn't being added by an overlay you have defined?
