From: "rawquartz" <rawquartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svt-av1: 4.1.0 -> 4.3.0
Date: Tue, 10 Nov 2026 21:11:18 +0000
Message-ID: <542543.c6779369304@nixpkgs.nixlore.dev>
In-Reply-To: <542543@nixpkgs.nixlore.dev>
References: <542543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542543#issuecomment-6779369304
X-GitHub-Login: rawquartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be superseded by https://github.com/NixOS/nixpkgs/pull/590616, which updates to `4.3.1`, switches `src` from the now read-only GitLab repo to the new canonical GitHub repo (https://github.com/AOMediaCodec/SVT-AV1/commit/e3d63405f9ba8219913a7276c2c47d10e5d022fe), and sets `ignoredVersions = "-"` in `gitUpdater` so `-rc` and `-cqp-extended` tags are skipped in future updates.

_This comment was edited to point to new 4.3.1 PR instead of the old (closed) 4.3.0 one._
