From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: use log levels
Date: Tue, 14 Apr 2026 09:34:26 +0000
Message-ID: <491742.c4242853688@nixpkgs.nixlore.dev>
In-Reply-To: <491742@nixpkgs.nixlore.dev>
References: <491742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491742#issuecomment-4242853688
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well... if you mean running all NixOS tests, that's extremely expensive, you can't have that in normal GitHub CI.  Hydra.nixos.org spends about 24h on that if doing nothing else.
