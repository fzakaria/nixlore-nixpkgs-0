From: "Mahdi-zarei" <Mahdi-zarei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] throne: 1.2.4 -> 1.3.1
Date: Wed, 30 Sep 2026 11:12:07 +0000
Message-ID: <566708.c5910001472@nixpkgs.nixlore.dev>
In-Reply-To: <566708@nixpkgs.nixlore.dev>
References: <566708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566708#issuecomment-5910001472
X-GitHub-Login: Mahdi-zarei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or you could do something on your side to simplify getting a locked version of `srslist.h` for a specific version of Throne.

I will most likely make it a release file, and have it downloaded for each CI run, then we could apply the same logic in the build flow of nix package.
