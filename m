From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] ncspot: 1.3.0 -> 1.3.1
Date: Sat, 27 Sep 2025 05:42:06 +0000
Message-ID: <438048.c3341249875@nixpkgs.nixlore.dev>
In-Reply-To: <438048@nixpkgs.nixlore.dev>
References: <438048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438048#issuecomment-3341249875
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that Rust 1.88 was introduced into stable here https://github.com/NixOS/nixpkgs/commit/b5db1a3769bd00a6fdf385a73fea6daf0e6df418.

As the cherry-picked commit requires modification, I have made the changes in a new PR (https://github.com/NixOS/nixpkgs/pull/446525) to backport the fix to `ncspot` to stable.
