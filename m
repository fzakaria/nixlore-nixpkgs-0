From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Mon, 23 Mar 2026 07:30:18 +0000
Message-ID: <478109.c4108560093@nixpkgs.nixlore.dev>
In-Reply-To: <478109@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#issuecomment-4108560093
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably more test regressions can be found inside
https://hydra.nixos.org/eval/1823783?filter=nixos.tests.allDrivers&compare=1823690#tabs-now-fail
e.g. https://hydra.nixos.org/build/324720946/nixlog/14/tail
but it's always a question _who_ is supposed to be taking care of this kind of regressions.
