From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.05] python3Packages.ansible: 11.4.0 -> 11.8.0
Date: Wed, 13 Aug 2025 21:36:15 +0000
Message-ID: <431635.c3185909285@nixpkgs.nixlore.dev>
In-Reply-To: <431635@nixpkgs.nixlore.dev>
References: <431635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431635#issuecomment-3185909285
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about these `python312Packages.pytest-ansible` failures on darwin?

@wolfgangwalther 

Not caused by this; they are already broken ([python312Packages.pytest-ansible.aarch64-darwin](https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.05-darwin/python312Packages.pytest-ansible.aarch64-darwin) [python312Packages.pytest-ansible.x86_64-darwin](https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.05-darwin/python312Packages.pytest-ansible.x86_64-darwin), [python313Packages.pytest-ansible.aarch64-darwin](https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.05-darwin/python313Packages.pytest-ansible.aarch64-darwin), [python313Packages.pytest-ansible.x86_64-darwin](https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.05-darwin/python313Packages.pytest-ansible.x86_64-darwin)).
