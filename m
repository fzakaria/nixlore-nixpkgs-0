From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: fix darwin builds and unbreak (1/4)
Date: Sun, 01 Nov 2026 22:09:58 +0000
Message-ID: <581955.r5730461081@nixpkgs.nixlore.dev>
In-Reply-To: <581955@nixpkgs.nixlore.dev>
References: <581955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581955#pullrequestreview-5730461081
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

For `acme-dns`, we'll need to use a similar approach to what we did for `headscale` and `backrest` using `libredirect`: https://github.com/NixOS/nixpkgs/pull/385346/changes/b343f7a126f0c197d4c18b7d51ad7c935273348e
