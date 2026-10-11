From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: add options to accept empty segments in suffix and prefix
Date: Sun, 11 Oct 2026 14:42:24 +0000
Message-ID: <572812.rc4241973614@nixpkgs.nixlore.dev>
In-Reply-To: <572812.patch.b4855c57ae2b@nixpkgs.nixlore.dev>
References: <572812@nixpkgs.nixlore.dev> <572812.patch.b4855c57ae2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572812#discussion_r4241973614
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh

If `--prefix-unchecked` is added for compatibility, shouldn't it also be added here?
