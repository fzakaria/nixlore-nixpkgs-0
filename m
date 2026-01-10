From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable on darwin
Date: Sat, 10 Jan 2026 22:02:07 +0000
Message-ID: <477359.c3733601404@nixpkgs.nixlore.dev>
In-Reply-To: <477359@nixpkgs.nixlore.dev>
References: <477359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477359#issuecomment-3733601404
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alrighty. I've done my best to consolidate darwin.patch down to just diff changes.
I agree, I like this a lot more. I think its ready for review. I've written a quick test.c, and I was able to import and use libwayland on macOS to print simple info out to terminal using test.c (Not included in commit changes). wayland-protocol and wayland-scanner work too, and I'm hoping upstream nixpkgs will merge my changes for now, until upstream wayland mr481 is merged.
