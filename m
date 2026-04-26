From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: 11.4.1 -> 12.0.2, nixos/limine: update
Date: Sun, 26 Apr 2026 07:28:02 +0000
Message-ID: <513561.c4321528925@nixpkgs.nixlore.dev>
In-Reply-To: <513561@nixpkgs.nixlore.dev>
References: <513561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513561#issuecomment-4321528925
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically I'm talking about this part:

https://github.com/NixOS/nixpkgs/blob/52e763db75b9932598915acbd74117ee124e177b/nixos/modules/system/boot/loader/limine/limine-install.py#L549-L556

where an option could be added to not pass a checksum, but it can be a security issue and I haven't seen a good reason to add support for it.
