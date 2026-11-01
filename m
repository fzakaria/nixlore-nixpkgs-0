From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libarchive: double-free vulnerability in rar5 decompression logic via dangling filtered_buf pointer in init_unpack()
Date: Sun, 01 Nov 2026 14:33:22 +0000
Message-ID: <537359.c6559348908@nixpkgs.nixlore.dev>
In-Reply-To: <537359@nixpkgs.nixlore.dev>
References: <537359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537359#issuecomment-6559348908
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in 3.8.8 (https://github.com/mmatuska/libarchive/commit/f774f03b40cb109348e5c6d52b59c864e3cfa8e8). libarchive is on 3.8.9 on stable and unstable.
