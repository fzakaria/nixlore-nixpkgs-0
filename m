From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysnmplib: disable on python >=3.12
Date: Fri, 20 Feb 2026 07:44:02 +0000
Message-ID: <492283.c3932210810@nixpkgs.nixlore.dev>
In-Reply-To: <492283@nixpkgs.nixlore.dev>
References: <492283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492283#issuecomment-3932210810
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to be broken for "python >=3.12", so I think we should exclude it from future builds.

Not according to Hydra: https://hydra.nixos.org/eval/1823014?filter=pysnmplib&compare=1823009&full=
