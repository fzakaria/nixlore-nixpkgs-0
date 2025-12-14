From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: fix handling of fallback URLs
Date: Sun, 14 Dec 2025 18:56:02 +0000
Message-ID: <470643.rc2617401278@nixpkgs.nixlore.dev>
In-Reply-To: <470643.patch.23236b331d06@nixpkgs.nixlore.dev>
References: <470643@nixpkgs.nixlore.dev> <470643.patch.23236b331d06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470643#discussion_r2617401278
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh

This is essentially equivalent to `urls=("$urls2")`. Even though it behaves like a plain variable, it is probably not ideal in the long run.

Nevertheless, it is still a good workaround.

Pinging @wolfgangwalther @MattSturgeon for input.
