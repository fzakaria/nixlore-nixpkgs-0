From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitea-actions-runner: Doesn't start due to a permission issue with the docker socket
Date: Tue, 16 Dec 2025 21:13:38 +0000
Message-ID: <471460.c3662403907@nixpkgs.nixlore.dev>
In-Reply-To: <471460@nixpkgs.nixlore.dev>
References: <471460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471460#issuecomment-3662403907
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nvm it was because the label was `ubuntu-latest:docker` instead of `ubuntu-latest:docker://gitea/runner-images:ubuntu-latest`
