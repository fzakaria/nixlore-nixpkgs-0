From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitro: init at 0.3
Date: Thu, 11 Sep 2025 05:37:32 +0000
Message-ID: <441378.c3277951746@nixpkgs.nixlore.dev>
In-Reply-To: <441378@nixpkgs.nixlore.dev>
References: <441378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441378#issuecomment-3277951746
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. It looks like those functions are a part of [POSIX.1-2024](https://pubs.opengroup.org/onlinepubs/9799919799.2024edition/), which MacOS appears to not implement. Nitro only explicitly targets Linux and NetBSD, though NetBSD support is lacking in the latest release compared to the master branch, and FreeBSD also appears to implement the missing functions. Should I specifically remove darwin from the unix list, or should I limit it to specifically Linux and maybe NetBSD or FreeBSD?
