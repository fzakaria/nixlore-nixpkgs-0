From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] k3s: update all packages
Date: Thu, 12 Mar 2026 19:45:13 +0000
Message-ID: <498764.c4049554191@nixpkgs.nixlore.dev>
In-Reply-To: <498764@nixpkgs.nixlore.dev>
References: <498764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498764#issuecomment-4049554191
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @jonhermansen,

I can't replicate the problem you are referencing. K3s 1.35.2 package is building fine in nixpkgs ([see hydra](https://hydra.nixos.org/eval/1823534?filter=k3s_1_35&compare=1823524&full=)). Also building fine from master branch. Tests are good also. My production setup with multiple hosts and archs ({x86_64,aarch64}-linux) is also fine.
Until replication of issue, I suggest you investigate this as being particular to your host.
Please, open an issue for tracking the issue you are having. And provide further information to facilitate investigation.
