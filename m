From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: fwupd is broken with secureboot
Date: Tue, 23 Jun 2026 14:13:28 +0000
Message-ID: <534574.c4780147995@nixpkgs.nixlore.dev>
In-Reply-To: <534574@nixpkgs.nixlore.dev>
References: <534574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534574#issuecomment-4780147995
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, it works on my machine...

Can you please run `systemctl status fwupd-efi.service` after running `fwupdmgr refresh`?
