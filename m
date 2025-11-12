From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 5.6.2 -> 5.7.0
Date: Wed, 12 Nov 2025 18:41:28 +0000
Message-ID: <461003.c3523400964@nixpkgs.nixlore.dev>
In-Reply-To: <461003@nixpkgs.nixlore.dev>
References: <461003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461003#issuecomment-3523400964
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running nixpkgs-review [here](https://github.com/limwa/nixpkgs-review-gha/actions/runs/19308325720). The result will be posted when it finishes.

EDIT: It seems that a `staging-next` iteration was just merged, and Hydra still hasn't finished the build for `electron`. Because of that, `nixpkgs-review` is trying to build it, even though it does not depend on `podman`. It doesn't look like the review will finish at all, so I'll wait until Hydra finishes building `electron` to run `nixpkgs-review` again. [Job](https://hydra.nixos.org/build/312896622)
