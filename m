From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs_20
Date: Sun, 30 Nov 2025 23:01:29 +0000
Message-ID: <466605.c3593761397@nixpkgs.nixlore.dev>
In-Reply-To: <466605@nixpkgs.nixlore.dev>
References: <466605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466605#issuecomment-3593761397
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you building on a ZFS filesystem with `utf8only` set? https://github.com/nodejs/node/issues/57209
