From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libarchive: heap overflow oob read while parsing a tar archive contains a pax extended header
Date: Sun, 01 Nov 2026 14:37:49 +0000
Message-ID: <542121.c6559397424@nixpkgs.nixlore.dev>
In-Reply-To: <542121@nixpkgs.nixlore.dev>
References: <542121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542121#issuecomment-6559397424
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in 3.8.9 (https://github.com/mmatuska/libarchive/commit/ffc1114f84953b9b9c79a36798e534d07194e85b). libarchive is on 3.8.9 on stable and unstable.
