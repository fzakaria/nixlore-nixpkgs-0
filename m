From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper, libswell: fix directory opening
Date: Mon, 24 Nov 2025 00:22:58 +0000
Message-ID: <464248.c3568522175@nixpkgs.nixlore.dev>
In-Reply-To: <464248@nixpkgs.nixlore.dev>
References: <464248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464248#issuecomment-3568522175
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like we're also missing PRELOAD_GDK=1 in the make flags

Do you know what it does in practice? I've looked at the makefile and it also builds/works fine without it. Can't tell a difference from the normal bundle.

Unless you'd rather go the described way regardless.
