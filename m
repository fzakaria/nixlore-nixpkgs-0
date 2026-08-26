From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: enable strictDeps
Date: Wed, 26 Aug 2026 06:40:00 +0000
Message-ID: <551829.r5027439539@nixpkgs.nixlore.dev>
In-Reply-To: <551829@nixpkgs.nixlore.dev>
References: <551829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551829#pullrequestreview-5027439539
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The change is straightforward, and I don't see any obvious issues that `strictDeps` would introduce after checking dependencies. I tested the compilers on `aarch64-darwin` and `aarch64-linux`; everything appears to work as expected.

Reviewed-by: zinzilulo <zinzilulo@users.noreply.github.com>
