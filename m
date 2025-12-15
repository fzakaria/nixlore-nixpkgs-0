From: "5310" <5310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sunshine: no mouse/keyboard input: Permission denied
Date: Mon, 15 Dec 2025 08:39:34 +0000
Message-ID: <455737.c3654440693@nixpkgs.nixlore.dev>
In-Reply-To: <455737@nixpkgs.nixlore.dev>
References: <455737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455737#issuecomment-3654440693
X-GitHub-Login: 5310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `hardware.uinput.enable = true;` and adding my user to the `uinput` group does also fix it for me! Hopefully this module can be fixed upstream soon!
