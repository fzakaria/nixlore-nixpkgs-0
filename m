From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot.tmp: also clean /var/tmp on boot when cleanOnBoot is set
Date: Thu, 25 Jun 2026 14:39:26 +0000
Message-ID: <523600.c4800568563@nixpkgs.nixlore.dev>
In-Reply-To: <523600@nixpkgs.nixlore.dev>
References: <523600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523600#issuecomment-4800568563
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We override specifilally /etc/tmpfiles.d/tmp.conf, i don't expect this file to change upstream, and even if it will, people with `boot.tmp.cleanOnBoot = true` definetly want our rules override instead of upstream tmp cleaning
