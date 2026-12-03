From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/pelican-panel: enable plugin support
Date: Thu, 03 Dec 2026 11:52:31 +0000
Message-ID: <589604.c7377293280@nixpkgs.nixlore.dev>
In-Reply-To: <589604@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604#issuecomment-7377293280
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we maybe package the plugins like Nextcloud does?

I would rather not package them inside of nixpkgs if we can avoid it, especially since pelican's plugins aren't very complex to install and have little/no build process. It seems like way more of a maintenance burden than it's worth to me. However, the way I intend to set this up shouldn't prevent people from using packages from external repos (e.g. the NUR) to package plugins if they so desire.
