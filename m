From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: introduce patch to fix crashing issue
Date: Sun, 20 Jul 2025 20:50:54 +0000
Message-ID: <427003.r3036177397@nixpkgs.nixlore.dev>
In-Reply-To: <427003@nixpkgs.nixlore.dev>
References: <427003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427003#pullrequestreview-3036177397
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested locally on x86_64-linux, and can confirm the patch does fix the crash.

Looks to be the same patch here: https://gitlab.gnome.org/GNOME/gimp/-/commit/1685c86af5d6253151d0056a9677ba469ea10164.diff

Reviewed-by: jonhermansen <jonhermansen@users.noreply.github.com>
