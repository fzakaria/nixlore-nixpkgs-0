From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] discourse: use newer openssl gem to fix mail sending problems
Date: Wed, 10 Dec 2025 16:48:43 +0000
Message-ID: <469642.c3638029751@nixpkgs.nixlore.dev>
In-Reply-To: <469642@nixpkgs.nixlore.dev>
References: <469642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469642#issuecomment-3638029751
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We noticed this being broken on 25.11 in the first place and that's also the version on which we run this patch. `nixosTests.discourse` also succeeds.
