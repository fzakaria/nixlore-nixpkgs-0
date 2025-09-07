From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: ovpn-dco
Date: Sun, 07 Sep 2025 04:22:05 +0000
Message-ID: <440466.c3263453243@nixpkgs.nixlore.dev>
In-Reply-To: <440466@nixpkgs.nixlore.dev>
References: <440466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440466#issuecomment-3263453243
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can't. that's not a limitation of nixos, that's a limitation of linux. modprobe aliases, like you did, only affect modprobe commands. (e.g. `modprobe ovpn-dco` will load ovpn).

in order to change the name the module identifies itself with to the kernel, you need to rebuild the module. and since it's in tree, that means recompiling the kernel with a patch most likely.
