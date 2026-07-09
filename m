From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: swtpm fails to create statedir (/var/lib/swtpm-localca)
Date: Thu, 09 Jul 2026 09:49:45 +0000
Message-ID: <537295.c4923778694@nixpkgs.nixlore.dev>
In-Reply-To: <537295@nixpkgs.nixlore.dev>
References: <537295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537295#issuecomment-4923778694
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a. create the directory using `systemd-tmpfiles` 

In favor of doing this. But I'd introduce a new module for swtpm for it, since `/var/lib/swtpm-localca` is a path taken from swtpm's default location.
