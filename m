From: "mettavi" <mettavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice-stable: NoSuchElementException
Date: Sun, 30 Aug 2026 14:17:37 +0000
Message-ID: <557751.c5469210238@nixpkgs.nixlore.dev>
In-Reply-To: <557751@nixpkgs.nixlore.dev>
References: <557751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557751#issuecomment-5469210238
X-GitHub-Login: mettavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reply.

The `libreoffice` binaries were all under the path `/nix/store/a8fikizhvk64yhf6gglb50fki3szsccv-libreoffice-26.2.5.2/lib/libreoffice/program/`. See the logs output in my original report.

I am running on Gnome Desktop version 50.4 (Wayland). I have XWayland enabled, but I don't know how to force Libreoffice to use it. I will see if I can find out.

I reverted back to `libreoffice-fresh v. 26.2.1.2`, commit hash `8b7dc2ca50dd99ca3af5af1436b06b5adb1e54c9` and the problem went away.
