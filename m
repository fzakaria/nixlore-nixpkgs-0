From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zig: zig 0.16 stdenv can't build anything
Date: Tue, 09 Jun 2026 02:15:30 +0000
Message-ID: <529540.c4655388448@nixpkgs.nixlore.dev>
In-Reply-To: <529540@nixpkgs.nixlore.dev>
References: <529540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529540#issuecomment-4655388448
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so, you probably can work around it by using `pkgsStatic` on top. There's no promise of stability with `pkgsZig` because Zig is not 1.0.
