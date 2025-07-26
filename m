From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang: init at 20.x
Date: Sat, 26 Jul 2025 14:24:34 +0000
Message-ID: <428306.c3121982553@nixpkgs.nixlore.dev>
In-Reply-To: <428306@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306#issuecomment-3121982553
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we should add all these old flangs. Flang was only stabilised in LLVM 20, and it seems a bit weird to be adding a new package with a bunch of old versions that are already obsolete.

Older versions were included just in case someone really needs them for compatibility or testing. That being said, I’m happy to remove them if minimalism is preferred.
