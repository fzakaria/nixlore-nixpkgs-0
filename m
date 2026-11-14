From: "hmac" <hmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libopenshot: fix build on darwin
Date: Sat, 14 Nov 2026 15:14:45 +0000
Message-ID: <587660.c6879510404@nixpkgs.nixlore.dev>
In-Reply-To: <587660@nixpkgs.nixlore.dev>
References: <587660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587660#issuecomment-6879510404
X-GitHub-Login: hmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yes good catch - I think we need to update the rpath in the demo binary to point to libopenshot-audio in the nix store. I've amended that into the same commit.
