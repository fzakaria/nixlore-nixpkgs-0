From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aws-lc: allow building with prefixed symbols
Date: Sat, 21 Nov 2026 23:03:41 +0000
Message-ID: <581545.c7070616023@nixpkgs.nixlore.dev>
In-Reply-To: <581545@nixpkgs.nixlore.dev>
References: <581545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581545#issuecomment-7070616023
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR title seems misleading. This is a major breaking change to any existing users of the `aws-lc` package.

I also don't understand the motivation. This support upstream is to allow installing AWS-LC in parallel with OpenSSL, but this is already possible on Nix. In fact, it was previously trivial to switch on a per-application basis using `package.override { openssl = aws-lc; }`, which is no longer possible.
