From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] usb-modeswitch: fix systemd service
Date: Wed, 03 Jun 2026 19:24:43 +0000
Message-ID: <527559.r4422005759@nixpkgs.nixlore.dev>
In-Reply-To: <527559@nixpkgs.nixlore.dev>
References: <527559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527559#pullrequestreview-4422005759
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with a Huawei Surfstick on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/527559/commits/459396abf98ac07dd8cfa0613ff52a39215bde84) onto [current `nixos-26.05`](https://github.com/NixOS/nixpkgs/tree/b51242d7d43689db2f3be91bd05d5b24fbb469c4).  Works great.  Thanks for fixing!

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
