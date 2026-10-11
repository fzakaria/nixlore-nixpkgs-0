From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vfio: init module
Date: Sun, 11 Oct 2026 11:13:13 +0000
Message-ID: <570521.c6108421532@nixpkgs.nixlore.dev>
In-Reply-To: <570521@nixpkgs.nixlore.dev>
References: <570521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570521#issuecomment-6108421532
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I really do not know if this approach is correct IMO.

Yeah, I am also not sure this works in all cases.
But I am not aware of any better way to solve driver binding conflicts/priorities that is not on a case-by-case basis (i.e. by covering all the conflicts as softdeps).

I also thought about adding more tests, but running nested QEMU isn't trivial.
