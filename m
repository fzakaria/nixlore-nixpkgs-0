From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix openssl related tests
Date: Sat, 18 Apr 2026 03:38:07 +0000
Message-ID: <510554.c4272584564@nixpkgs.nixlore.dev>
In-Reply-To: <510554@nixpkgs.nixlore.dev>
References: <510554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510554#issuecomment-4272584564
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am apparently not able to build git-minimal required for node v25.

I ran into this issue on my Linux builder. I was able to work around it by creating a new dataset in my pool with `-o utf8only=off -o normalization=none` and mounting it at `/nix/var/nix/builds`.
