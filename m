From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akkoma-admin-fe: use cctools libtool on darwin to fix node-sass build
Date: Sat, 16 May 2026 18:31:05 +0000
Message-ID: <521010.r4304076241@nixpkgs.nixlore.dev>
In-Reply-To: <521010@nixpkgs.nixlore.dev>
References: <521010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521010#pullrequestreview-4304076241
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I have no ability to verify this, but I believe that you have and I am confident that this is not going to break the build for any other platform.

I would just suggest to change `hostPlatform` to `buildPlatform` for correctness, even though they are going to be the same in practice.
