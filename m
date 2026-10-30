From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `meta.broken` not populated from `meta.problems`?
Date: Fri, 30 Oct 2026 14:59:37 +0000
Message-ID: <580965.c6525864733@nixpkgs.nixlore.dev>
In-Reply-To: <580965@nixpkgs.nixlore.dev>
References: <580965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580965#issuecomment-6525864733
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I misinterpreting something or is this actually a bug?

This behaviour is controlled by `stdenv.mkDerivation`.
I'll need to look into the `meta.problems` implementation to answer this question.

Pinging @infinisil who authored such implementation.
