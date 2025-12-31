From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] prefetch-npm-deps: add cacheVersion for packument support
Date: Wed, 31 Dec 2025 07:19:12 +0000
Message-ID: <470517.c3701612213@nixpkgs.nixlore.dev>
In-Reply-To: <470517@nixpkgs.nixlore.dev>
References: <470517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470517#issuecomment-3701612213
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My initial hunch would be that it’s introduced by this PR for the sole reason that now we’re writing multiple cache entries to one index, but that wouldn’t explain why it’s different across systems — can you repro the hash mismatch on the same system the hash was originally computed on?
