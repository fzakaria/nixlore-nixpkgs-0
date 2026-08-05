From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: add MODULE_DECOMPRESS to common-config.nix
Date: Wed, 05 Aug 2026 21:05:09 +0000
Message-ID: <546157.c5197339460@nixpkgs.nixlore.dev>
In-Reply-To: <546157@nixpkgs.nixlore.dev>
References: <546157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546157#issuecomment-5197339460
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `grep -vE '(CRC32|dict=1MiB)'`

That’s a logical error: you have excluded the modules compressed with CRC32 **or** a 1 MiB dictionary, while you meant to exclude the modules compressed with CRC32 **and** a 1 MiB dictionary.
