From: "mcsimw" <mcsimw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: fix allowBitmaps option with recent fontconfig versions
Date: Wed, 08 Oct 2025 15:44:26 +0000
Message-ID: <449715.c3382177375@nixpkgs.nixlore.dev>
In-Reply-To: <449715@nixpkgs.nixlore.dev>
References: <449715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449715#issuecomment-3382177375
X-GitHub-Login: mcsimw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acid-bong  I would also like to add that I am not sure exactly what caused this file to get generated as of yesterday by nixpkgs. Fontconfig was updated last about a month ago in the nixos-unstable branch and I keep my nixpkgs updated pretty frequently. I would have noticed earlier if that was an issue. So the title of PR/commit/my description of the cause of this problem might not be accurate.

The fontconfig package might not be generating it, perhaps some other package that got updated. I'm not too sure🤷🏻‍♂️

Anyways that new file that's getting generated 70-no-bitmaps-except-emoji.conf has to be either removed or modified in some way for bitmap fonts to work on nixos (outside a tty session)
