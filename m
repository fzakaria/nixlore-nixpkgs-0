From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Fri, 21 Aug 2026 21:00:00 +0000
Message-ID: <481112.c5375361066@nixpkgs.nixlore.dev>
In-Reply-To: <481112@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#issuecomment-5375361066
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since GRUB releng has historically been pretty bad/regression‐filled, and this is the first release in a few years, we should be conservative with testing before merging this, especially as we move towards not using GRUB on the ISO and for any new installs and maintaining it for compatibility.

I added this to the merge queue, but then remembered this comment. I'd like to hear more about this.

We should look into what testing should be done for this. I migrated a real machine to EFI GRUB, but we should also test the installer too.

Do you have a link to not using GRUB on the ISO?
