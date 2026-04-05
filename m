From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: introduce --run0 flag
Date: Sun, 05 Apr 2026 20:57:04 +0000
Message-ID: <507054.c4189516960@nixpkgs.nixlore.dev>
In-Reply-To: <507054@nixpkgs.nixlore.dev>
References: <507054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507054#issuecomment-4189516960
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the quick reply & valuable feedback!

> Allocating a TTY in SSH is messy and a hack and causes all kinds of issues.

I wasn't aware, good to know

> maybe what we need is an authentication abstraction that would also make adding support for things like doas easier in the future.

yeah just adding `run0` everywhere as an argument is not sustainable, and an authentication abstraction would allow for more complex logic (which would be required for TTY-less run0 authentication)

I'll see what I can come up with, closing this for now
