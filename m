From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: support building from source repositories
Date: Mon, 16 Nov 2026 17:26:13 +0000
Message-ID: <570813.r5924358188@nixpkgs.nixlore.dev>
In-Reply-To: <570813@nixpkgs.nixlore.dev>
References: <570813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570813#pullrequestreview-5924358188
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the finalAttrs.version stuff LGTM. I think it's a bit simpler than all this.

I built the suggested change for aarch64-multiplatform, aarch64-multiplatform-musl, musl64 and pkgsStatic, from both the tarball and a https://github.com/git/git checkout. Configure picks up the host curl-config in every case, and the closures contain only host curl.

What do you think?
