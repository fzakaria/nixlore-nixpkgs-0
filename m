From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: fix build with Qt 6.10
Date: Thu, 16 Oct 2025 12:47:46 +0000
Message-ID: <452548.c3410740729@nixpkgs.nixlore.dev>
In-Reply-To: <452548@nixpkgs.nixlore.dev>
References: <452548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452548#issuecomment-3410740729
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, thanks! I used `fetchpatch2` because I thought it was preferred these days. It's a bit odd that only `fetchpach2` has problems with hash stability since the only difference seems to be a current version of `patchutils`.

However, after some researching about the `--full-index` option, I think it's generally a good idea to provide that option regardless of our `fetchpatch` version.

PR updated to include that option in the patch URL.
