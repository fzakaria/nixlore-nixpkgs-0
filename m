From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Tue, 08 Dec 2026 21:53:53 +0000
Message-ID: <598551.rc4848286996@nixpkgs.nixlore.dev>
In-Reply-To: <598551.rc4838589756@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev> <598551.rc4838589756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#discussion_r4848286996
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix

I dropped the unused entries in a separate commit.
(There has already been a dead entry before this PR.)
