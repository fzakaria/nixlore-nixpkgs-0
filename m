From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peertube: 7.2.3 -> 7.3.0
Date: Mon, 15 Sep 2025 18:35:11 +0000
Message-ID: <443185.c3293442279@nixpkgs.nixlore.dev>
In-Reply-To: <443185@nixpkgs.nixlore.dev>
References: <443185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443185#issuecomment-3293442279
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I couldn't find a solution to the problem that @hoh mentioned.
I hope anybody can help me.

The program wants to write to the package dir.
It tries to make the directory `/nix/store/...-peertube-7.3.0/storage` and `nix/store/...-peertube-7.3.0/storage/uploads` after that.

The issue might be in the module. The package itself builds fine (on arm64 and x86_64).
