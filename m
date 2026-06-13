From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.idea: dialogs do not display properly
Date: Sat, 13 Jun 2026 16:12:28 +0000
Message-ID: <531200.c4699063294@nixpkgs.nixlore.dev>
In-Reply-To: <531200@nixpkgs.nixlore.dev>
References: <531200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531200#issuecomment-4699063294
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNOME has been Wayland-only for a few versions and IDEA 2026.1 does in fact default to Wayland as well.

Can you provide the commit sha's of the nixpkgs update you did, as well as a log of `idea`? That will make bisecting this issue a bit easier. I can't reproduce it, but I'm also not running on unstable.
