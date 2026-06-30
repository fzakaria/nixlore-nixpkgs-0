From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [26.05] lasuite-docs: 5.1.0 -> 5.3.0
Date: Tue, 30 Jun 2026 05:06:22 +0000
Message-ID: <535409.c4840072512@nixpkgs.nixlore.dev>
In-Reply-To: <535409@nixpkgs.nixlore.dev>
References: <535409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535409#issuecomment-4840072512
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra fails now with "Output limit exceeded", which is 4 GiB on sum of output NARs (uncompressed).
https://hydra.nixos.org/build/333450248#tabs-buildsteps
