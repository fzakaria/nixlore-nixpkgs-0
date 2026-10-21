From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: CA roots compiled into binaries
Date: Wed, 21 Oct 2026 07:39:31 +0000
Message-ID: <576544.c6310722368@nixpkgs.nixlore.dev>
In-Reply-To: <576544@nixpkgs.nixlore.dev>
References: <576544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576544#issuecomment-6310722368
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that #576713 fixes it for librewolf durably ~~it doesn't use the system store~~. Maybe it should not be ticked yet.

Edit: It actually uses the system store even when a copy is still in libxul, at least by default.
