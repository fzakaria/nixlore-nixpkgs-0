From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aws-lc: allow building with prefixed symbols
Date: Sun, 01 Nov 2026 03:19:21 +0000
Message-ID: <581545.r5725639213@nixpkgs.nixlore.dev>
In-Reply-To: <581545@nixpkgs.nixlore.dev>
References: <581545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581545#pullrequestreview-5725639213
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

overall this seems fine, but unfortunately the handling of distribution packaging is a bit broken on macos. we've proposed what we *think* is a reasonable fix.

also left a few non-blocking comments about metadata and tests, but feel free to leave those for a follow-up if we just want to get this fixed quickly. we can handle cleaning those up.
