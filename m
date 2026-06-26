From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow to pass extra initrd archives to the bootloader
Date: Fri, 26 Jun 2026 10:38:10 +0000
Message-ID: <534265.r4578763538@nixpkgs.nixlore.dev>
In-Reply-To: <534265@nixpkgs.nixlore.dev>
References: <534265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534265#pullrequestreview-4578763538
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! One final nit, the last commit message says:

> containing firmware blobs is placed on the ESP by macOS and needs to be

The firmware blobs are placed there by the Asahi Linux installer, not MacOS.

Reviewed-by: flokli <flokli@users.noreply.github.com>
