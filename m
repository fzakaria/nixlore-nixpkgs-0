From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-enter: fix PATH for commands inside chroot
Date: Thu, 29 Jan 2026 07:29:19 +0000
Message-ID: <484931.c3815954738@nixpkgs.nixlore.dev>
In-Reply-To: <484931@nixpkgs.nixlore.dev>
References: <484931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484931#issuecomment-3815954738
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this target `staging-nixos` instead? Since this rebuilds all NixOS tests.
