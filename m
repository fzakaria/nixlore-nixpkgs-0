From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python314Packages.checksumdir
Date: Mon, 27 Jul 2026 12:55:53 +0000
Message-ID: <546110.c5091557437@nixpkgs.nixlore.dev>
In-Reply-To: <546110@nixpkgs.nixlore.dev>
References: <546110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546110#issuecomment-5091557437
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some silly recursive stuff is happening here 

https://github.com/to-mc/checksumdir/blob/f5a259e9689f4811ccb98619cf186e12479c7b06/checksumdir/__init__.py#L18-L26

perhaps delete the `checksumdir` dir in preInstallCheck ?
