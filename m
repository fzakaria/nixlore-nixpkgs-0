From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Tue, 08 Dec 2026 09:28:31 +0000
Message-ID: <598551.rc4838589756@nixpkgs.nixlore.dev>
In-Reply-To: <598551.r6237006586@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev> <598551.r6237006586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#discussion_r4838589756
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208092831.wFCZPbRO9iHdKnovV9EPxUCMaLPe59eXswPFnyEMDLc@z>

> diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix

Dropping `gitMinimal` from `buildInputs` means it should also be dropped from the package arguments.
