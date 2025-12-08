From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs-tramp: fails to download
Date: Mon, 08 Dec 2025 02:12:37 +0000
Message-ID: <468831.c3624195055@nixpkgs.nixlore.dev>
In-Reply-To: <468831@nixpkgs.nixlore.dev>
References: <468831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468831#issuecomment-3624195055
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the report.

NixOS 25.05 is now deprecated, NixOS 25.11 is now stable.

On stable (NixOS 25.11), `emacsPackages.tramp` is at version 2.8.0.3 and it builds on my machine.

The reason for the error is that `emacsPackages.tramp`  is at version 2.7.2.2 on NixOS 25.05 and that is no longer available on Elpa. I will open a PR to backport a more recent version to NixOS 25.05.
