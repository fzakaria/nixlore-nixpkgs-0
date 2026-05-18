From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix build on Darwin with newer clang
Date: Mon, 18 May 2026 07:00:45 +0000
Message-ID: <508837.c4475190333@nixpkgs.nixlore.dev>
In-Reply-To: <508837@nixpkgs.nixlore.dev>
References: <508837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508837#issuecomment-4475190333
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does appear to fix `samba` attribute build on aarch64-darwin while not breaking it on x86_64-darwin (and not rebuilding on non-darwin).  Direct casts look OK, too.
