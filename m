From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg-server: enable structuredAttrs
Date: Fri, 23 Oct 2026 14:42:42 +0000
Message-ID: <575634.c6367530354@nixpkgs.nixlore.dev>
In-Reply-To: <575634@nixpkgs.nixlore.dev>
References: <575634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575634#issuecomment-6367530354
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it on my m1 mac mini. It builds fine, and I stress tested it with a bunch of X11 clients running at once, drawing, resizing windows, and repeatedly connecting and disconnecting

Nothing broke that wasn't also broken without this change
