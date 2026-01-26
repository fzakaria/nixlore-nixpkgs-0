From: "jack10011101" <jack10011101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blivet-gui: compiling libblkid-rs for tratisd failed
Date: Mon, 26 Jan 2026 20:17:38 +0000
Message-ID: <484063.c3801571079@nixpkgs.nixlore.dev>
In-Reply-To: <484063@nixpkgs.nixlore.dev>
References: <484063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484063#issuecomment-3801571079
X-GitHub-Login: jack10011101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for curiosity, I will be happy if you can answer ❤️ 

I check the source code file:

https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/bl/blivet-gui/package.nix#L72

It did not get update since 7 months. I had installed blivet-gui with same command 1-2 months ago. It had worked.

Now I am on the same Fedora, same device.

As far as I understand the blivet-gui nix-package does not have a new version since I last installed. So why it does not work? It seems the dependency has been updated...? But all nix packages are immutable. That means they use specific versions of other immutable dependencies. Am I wrong?
