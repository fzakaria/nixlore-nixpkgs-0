From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.qtvirtualkeyboard: fix ELF non-determinism
Date: Fri, 21 Nov 2025 12:51:21 +0000
Message-ID: <452028.c3562902481@nixpkgs.nixlore.dev>
In-Reply-To: <452028@nixpkgs.nixlore.dev>
References: <452028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452028#issuecomment-3562902481
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, typically if the build is otherwise bit-by-bit reproducible, the build id will also be deterministic - in other words, once we fix #436698 the build id should also be the same each time without having to remove it.
