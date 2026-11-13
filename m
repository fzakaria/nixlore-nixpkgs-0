From: "Boosted-Bonobo" <Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrent-rasterbar-2_1_x: build dependencies with a newer C standard
Date: Fri, 13 Nov 2026 08:12:14 +0000
Message-ID: <587301.c6847684987@nixpkgs.nixlore.dev>
In-Reply-To: <587301@nixpkgs.nixlore.dev>
References: <587301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587301#issuecomment-6847684987
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the postUnpack phase for then? Since the code is already downloaded and unarchived.

It really isn't obvious for someone who doesn't know.

The [manual](https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases) is not helpful either, to make it understandable what these pre and post phases are for, only saying `Hook executed at the start/end of the X phase`.
