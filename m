From: "stevecheckoway" <stevecheckoway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yafc-ce: fails to launch on aarch64-darwin
Date: Thu, 25 Jun 2026 22:33:22 +0000
Message-ID: <530072.c4804735392@nixpkgs.nixlore.dev>
In-Reply-To: <530072@nixpkgs.nixlore.dev>
References: <530072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530072#issuecomment-4804735392
X-GitHub-Login: stevecheckoway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @TheColorman and @diamond-deluxe,

Sorry for the delayed response. I didn't notice either message. I'm happy to assist in debugging or testing. I'm only minimally familiar with Nix, however.

Looking at https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/ya/yafc-ce/package.nix, I don't see anything that would even hint at linking with libraries installed via HomeBrew. Could this be an issue with the SDL libraries rather than yafc-ce?
