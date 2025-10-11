From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davix: fix minimum cmake version error
Date: Sat, 11 Oct 2025 10:29:11 +0000
Message-ID: <450320.c3393163218@nixpkgs.nixlore.dev>
In-Reply-To: <450320@nixpkgs.nixlore.dev>
References: <450320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450320#issuecomment-3393163218
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee, I would suggest to upgrade davix instead, including also the patch for CMake 4 support that is already in the `devel` branch:

  * https://github.com/NixOS/nixpkgs/pull/450957
