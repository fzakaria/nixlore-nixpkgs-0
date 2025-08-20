From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Factor out the NixOS `meta.maintainers` module
Date: Wed, 20 Aug 2025 13:23:06 +0000
Message-ID: <431450.c3206327725@nixpkgs.nixlore.dev>
In-Reply-To: <431450@nixpkgs.nixlore.dev>
References: <431450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431450#issuecomment-3206327725
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only remaining points are significant changes to the module, which I believe should not be part of this PR.
- Customizing the maintainer validity check
- Perhaps unifying this with the `lib.maintainers` test somehow

This suggests that the PR is ready, or do you wish to perform another round of review?
