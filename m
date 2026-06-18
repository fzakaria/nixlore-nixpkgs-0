From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/systemd-xdg-autostart: init
Date: Thu, 18 Jun 2026 00:34:27 +0000
Message-ID: <522341.c4736750973@nixpkgs.nixlore.dev>
In-Reply-To: <522341@nixpkgs.nixlore.dev>
References: <522341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522341#issuecomment-4736750973
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't we just simply either wait for the generated autostart unit in the positive test case and simply verify that the autostart unit does not exist in the negative one?
