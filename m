From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch with --target-host stuck at copying files
Date: Fri, 07 Nov 2025 01:21:54 +0000
Message-ID: <459273.c3500061561@nixpkgs.nixlore.dev>
In-Reply-To: <459273@nixpkgs.nixlore.dev>
References: <459273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459273#issuecomment-3500061561
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Switch from unstable to 25.05 solved the problem

Please keep the issue open, because 25.05 won't be supported in a couple weeks, so this is not a solution.
Could be an -ng regression.
Try staying on unstable and setting `system.rebuild.enableNg = false;` does that help?
