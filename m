From: "Alxandr" <Alxandr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing configuration profile option for FRR
Date: Mon, 21 Jul 2025 06:59:06 +0000
Message-ID: <426912.c3095476760@nixpkgs.nixlore.dev>
In-Reply-To: <426912@nixpkgs.nixlore.dev>
References: <426912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426912#issuecomment-3095476760
X-GitHub-Login: Alxandr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not actually behave exactly the same though. I spent several hours trying to figure out why my setup worked on 1 machine (running proxmox) and not on the other (using nixos). Even setting `frr defaults` in the config did not solve the issue, but (did show me through vtysh config printing what was different between the two).
