From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-comp: add xrdb to PATH
Date: Mon, 21 Sep 2026 21:32:47 +0000
Message-ID: <565236.c5767820779@nixpkgs.nixlore.dev>
In-Reply-To: <565236@nixpkgs.nixlore.dev>
References: <565236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565236#issuecomment-5767820779
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it was the better way.
I prefer to add it in the module, like xwayland. Or [patching it](https://github.com/NixOS/nixpkgs/blob/71ee2b1b00f7c02db57d30cae4e020cd27d06ef7/pkgs/by-name/co/cosmic-greeter/package.nix#L34) if you'd rather keep it in the package
