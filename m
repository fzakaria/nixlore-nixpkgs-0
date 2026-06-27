From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-26.05] glycin-thumbnailer: init at 2.1.1
Date: Sat, 27 Jun 2026 07:17:49 +0000
Message-ID: <535267.r4584530290@nixpkgs.nixlore.dev>
In-Reply-To: <535267@nixpkgs.nixlore.dev>
References: <535267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535267#pullrequestreview-4584530290
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- The only technical breaking change here is the removal of the `.thumbnailer` files from the glycin-loaders output, but since these were never functional in the first place because we didn't build the thumbnailer executable before, I'd say this is fine.
- Verified that all of `glycin-thumbnailer{,.passthru.tests}` build on `x86_64-linux`
- Verified that I was able to generate a thumbnail by manually invoking the `glycin-thumbnailer` binary on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
