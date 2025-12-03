From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/waydroid: waydroid fails to start on latest nixpkgs unstable
Date: Wed, 03 Dec 2025 00:46:53 +0000
Message-ID: <459520.c3604546481@nixpkgs.nixlore.dev>
In-Reply-To: <459520@nixpkgs.nixlore.dev>
References: <459520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459520#issuecomment-3604546481
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It turns out to be an upstream issue that waydroid requires the 53 port. 🤦

Glad you found the issue, and thanks for the links; Do you think we can mention this within the module somewhere? Perhaps an assertion that port 53 would not be used by any other process is possible?

> I can't reproduce the nft problem anymore.

So my PR makes sense then? Is it an acceptable way to solve the waydroid module breaking by default on the latest kernel?
