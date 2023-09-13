From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/installer/tools: refactor to allow overriding installer tools.
Date: Wed, 13 Sep 2023 13:42:02 +0000
Message-ID: <249092.c1717661350@nixpkgs.nixlore.dev>
In-Reply-To: <249092@nixpkgs.nixlore.dev>
References: <249092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249092#issuecomment-1717661350
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, assigning to `systemPackages` would not require any change, thanks to `coercedTo`.

What would require a change, is using the value of `systemPackages`, since it will be an attrset then instead of a list. But I think that this is a far less common thing to do, especially in downstream configs.
