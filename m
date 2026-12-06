From: "sjagoe" <sjagoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: specialisation entries sort non-deterministically under their parent generation
Date: Sun, 06 Dec 2026 17:31:21 +0000
Message-ID: <545138.c7461674313@nixpkgs.nixlore.dev>
In-Reply-To: <545138@nixpkgs.nixlore.dev>
References: <545138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545138#issuecomment-7461674313
X-GitHub-Login: sjagoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just noticed this in nixos-26.11 release (`26.11.20261203.dd3cfca`), where my system using specialisations is now booting by default into the specialisation instead of the base configuration, due to filename sorting on the content hash.

This is quite a big change in behaviour where the default boot entry is non-deterministic, and could change with each generation.
