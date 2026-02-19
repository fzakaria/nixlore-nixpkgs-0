From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix: `nix-shell` changes `umask`
Date: Thu, 19 Feb 2026 22:24:54 +0000
Message-ID: <491853.c3930494388@nixpkgs.nixlore.dev>
In-Reply-To: <491853@nixpkgs.nixlore.dev>
References: <491853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491853#issuecomment-3930494388
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is caused by https://github.com/NixOS/nix/blob/3df67a83476179909f6ef49744032ad744d8b07b/src/libmain/shared.cc#L211 and should be raised in https://github.com/NixOS/nix
