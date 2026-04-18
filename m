From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parted: cleanup
Date: Sat, 18 Apr 2026 16:08:24 +0000
Message-ID: <510922.r4134668267@nixpkgs.nixlore.dev>
In-Reply-To: <510922@nixpkgs.nixlore.dev>
References: <510922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510922#pullrequestreview-4134668267
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Everything below built/tested on `x86_64-linux`, after rebasing [the commit](https://github.com/NixOS/nixpkgs/pull/510922/commits/2b8ac493fa82a616f4b6ee6bf8932f76b7515dda) onto [current nixos-unstable](https://github.com/NixOS/nixpkgs/tree/4bd9165a9165d7b5e33ae57f3eecbcb28fb231c9).

- [x] created/modified lots of partitions with `pyparted` (this isn't `parted`, but `parted` is a dependency of `pyparted`, so that suggests that the `parted` functionality still works)
- [x] `nixosTests.installer.{swraid,lvm,simpleUefiSystemdBoot}` build/pass (they use `parted` to create/modify partitions)

I am really not sure if we want to "face out" setting packages to `null`, or rather to "phase out" that (anti-)pattern?  However, english is not my mother tongue.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
