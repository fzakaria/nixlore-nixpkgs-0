From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-meta: 0.5.3 -> 25.12
Date: Sun, 26 Oct 2025 23:55:11 +0000
Message-ID: <452614.c3449027425@nixpkgs.nixlore.dev>
In-Reply-To: <452614@nixpkgs.nixlore.dev>
References: <452614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452614#issuecomment-3449027425
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @SuperSandro2000 for the feedback!
I would implement your suggestions tomorrow, but am seeing the following problem:

> This months releases are v25.10 with v0.2510.0 as the git tags. In the unlikely event of a patch release, it'd be v25.10.1 and v0.2510.1.

It would break with the `25.10.1` scheme.

I could do `inherit tag` instead if `tag = tag`, but your option still seems cleaner.
