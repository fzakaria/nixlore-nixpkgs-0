From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] swift: 6.2.4 -> 6.3.3
Date: Tue, 06 Oct 2026 12:45:49 +0000
Message-ID: <565702.rc4195411911@nixpkgs.nixlore.dev>
In-Reply-To: <565702.rc4190317377@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev> <565702.rc4190317377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702#discussion_r4195411911
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0001-replace-impure-paths.patch b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0001-replace-impure-paths.patch

That’s expected. `sigtool` doesn’t implement enough of `codesign`, and the alternatives have incompatible CLI interfaces. I’m preferring to fail in all situations rather than work in some and fail in others (e.g., sandboxing enabled).
