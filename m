From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests: `send_key` sends two separate keys instead of combination
Date: Tue, 07 Jul 2026 18:57:06 +0000
Message-ID: <532657.c4907400982@nixpkgs.nixlore.dev>
In-Reply-To: <532657@nixpkgs.nixlore.dev>
References: <532657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532657#issuecomment-4907400982
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~It looks like [a short wait](https://gitlab.com/engmark/root/-/merge_requests/1275/diffs?commit_id=f9a46c29fcbce91c52d7254db7bfcc7511babe67) is [_necessary_ for the test to run successfully](https://gitlab.com/qemu-project/qemu/-/work_items/3610#note_3533801335), despite using the same GNOME readiness command as the [nixpkgs tests](https://github.com/NixOS/nixpkgs/blob/3248c3a666dd2d2a9ebca1f063b411246ba1a6d6/nixos/tests/gnome.nix#L83).~~ This does not fix it.
