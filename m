From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: Add preCheckConfig
Date: Tue, 26 Aug 2025 14:22:34 +0000
Message-ID: <433539.c3224389436@nixpkgs.nixlore.dev>
In-Reply-To: <433539@nixpkgs.nixlore.dev>
References: <433539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433539#issuecomment-3224389436
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without this, many use cases will fail due to missing env vars for
secrets.

Since the check is run inside a derivation/build, I assume we're talking about _dummy_ secrets here?
