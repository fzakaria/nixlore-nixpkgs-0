From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: qt6.qtvirtualkeyboard
Date: Fri, 21 Nov 2025 13:03:46 +0000
Message-ID: <436698.c3562943065@nixpkgs.nixlore.dev>
In-Reply-To: <436698@nixpkgs.nixlore.dev>
References: <436698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436698#issuecomment-3562943065
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be influenced by parallelism: with `--cores 4` and lower I seem to consistently get the same result as hydra, with higher numbers I seem to consistently a different output, but interestingly, the same different output each time.

Sadly because the deviating output is the same each time I don't get to see the difference in build directories between different outputs, filed https://github.com/NixOS/nix/issues/14608 for that.
