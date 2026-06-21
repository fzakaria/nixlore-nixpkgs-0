From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ketch: init at 0.9.3
Date: Sun, 21 Jun 2026 00:05:51 +0000
Message-ID: <533656.rc3447684468@nixpkgs.nixlore.dev>
In-Reply-To: <533656@nixpkgs.nixlore.dev>
References: <533656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533656#discussion_r3447684468
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix

The commits that adds this should come before the one adding the package.  We try to make it so that each commit leaves Nixpkgs in a buildable state, but if `lib.maintainers.stepshi` is called before it exists, it will cause an error to be thrown.  Also, if you wait for #531634 to be merged, you can get of the maintainer commit entirely.
