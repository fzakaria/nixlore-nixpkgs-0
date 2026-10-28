From: "MaxWipfli" <MaxWipfli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync: fix build
Date: Wed, 28 Oct 2026 08:22:23 +0000
Message-ID: <578975.c6464185623@nixpkgs.nixlore.dev>
In-Reply-To: <578975@nixpkgs.nixlore.dev>
References: <578975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578975#issuecomment-6464185623
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, thanks! The [folks at #577387 pointed out that it would be great if you could split your changes into two commits](https://github.com/NixOS/nixpkgs/issues/577387#issuecomment-6446363952). This would make it easy to revert the one with the `patchelf` override once that is no longer required.

I've tested this locally and it builds and starts just fine for me.
