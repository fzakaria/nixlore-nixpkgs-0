From: "InvalidFunction0" <InvalidFunction0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gnome-shell
Date: Fri, 28 Nov 2025 21:13:09 +0000
Message-ID: <465940.c3590488688@nixpkgs.nixlore.dev>
In-Reply-To: <465940@nixpkgs.nixlore.dev>
References: <465940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465940#issuecomment-3590488688
X-GitHub-Login: InvalidFunction0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My configuration is at https://github.com/invalidfunction0/nixos. Be warned it is a MESS because I'm in the middle of refactoring it all.

The only package that requires webkitgtk according to `nix-store -q --referrers` is `gnome-shell`.

Here is the full [error log](https://github.com/user-attachments/files/23829653/errorlog.txt)
