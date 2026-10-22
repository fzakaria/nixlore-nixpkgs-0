From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: fix PATH in initrd udev rules
Date: Thu, 22 Oct 2026 17:38:51 +0000
Message-ID: <577472.c6347217010@nixpkgs.nixlore.dev>
In-Reply-To: <577472@nixpkgs.nixlore.dev>
References: <577472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577472#issuecomment-6347217010
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting that no one ever noticed this, I guess we don't have any udev rule that loads a program that actually does a PATH lookup.
