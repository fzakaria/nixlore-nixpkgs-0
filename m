From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaml-cpp: 0.8.0 -> 0.9.0
Date: Sat, 14 Feb 2026 18:00:55 +0000
Message-ID: <490173.c3902272061@nixpkgs.nixlore.dev>
In-Reply-To: <490173@nixpkgs.nixlore.dev>
References: <490173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490173#issuecomment-3902272061
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/aaa88999-2fcd-4541-ab8f-d3947ec2bf97

`rocmPackages.hipblaslt` is currently failing on Hydra, maybe that's why all of this is getting rebuilt locally?

https://hydra.nixos.org/build/321816732

So the things to exclude should be the `rocmPackages.mivisionx` packages (`-hip` and `-cpu`) I think.
