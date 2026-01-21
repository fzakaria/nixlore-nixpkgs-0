From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: / becomes world-writable
Date: Wed, 21 Jan 2026 12:14:05 +0000
Message-ID: <482057.c3777772906@nixpkgs.nixlore.dev>
In-Reply-To: <482057@nixpkgs.nixlore.dev>
References: <482057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482057#issuecomment-3777772906
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well you can't really run `nixos-rebuild switch` within a `nixos-enter` env. You should be running `nixos-rebuild boot` then reboot.
