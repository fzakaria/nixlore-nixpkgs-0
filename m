From: "epilys" <epilys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: meli
Date: Sat, 15 Nov 2025 10:04:10 +0000
Message-ID: <444564.c3536276752@nixpkgs.nixlore.dev>
In-Reply-To: <444564@nixpkgs.nixlore.dev>
References: <444564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444564#issuecomment-3536276752
X-GitHub-Login: epilys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gaykitty is it possible to generate a coredump to debug this? A `SIGSEGV` could be from the C dependencies, like libgpgme which are used in the tests.
