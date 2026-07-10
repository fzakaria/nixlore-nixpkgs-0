From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.maubot: migrate to pyproject
Date: Fri, 10 Jul 2026 11:52:42 +0000
Message-ID: <528120.c4934991603@nixpkgs.nixlore.dev>
In-Reply-To: <528120@nixpkgs.nixlore.dev>
References: <528120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528120#issuecomment-4934991603
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that seems to be the case indeed. I am having this issue after updating to the latest nixos-unstable. I could bisect if needed, but it also seems like sqlalchemy_1_3 never built successfully to begin with: https://hydra.nixos.org/job/nixos/unstable/nixpkgs.python314Packages.sqlalchemy_1_3.x86_64-linux/all (which is why I raised it here)
