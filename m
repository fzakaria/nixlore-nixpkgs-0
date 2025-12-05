From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-open
Date: Fri, 05 Dec 2025 12:45:28 +0000
Message-ID: <467145.c3616795203@nixpkgs.nixlore.dev>
In-Reply-To: <467145@nixpkgs.nixlore.dev>
References: <467145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467145#issuecomment-3616795203
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is something to be expected when using the latest Linux kernel with out of tree drivers. If you want your drivers to work consistently, stick to the NixOS default kernel (which currently is 6.12).

Edit: not saying we should not fix this, but just something to look out for
