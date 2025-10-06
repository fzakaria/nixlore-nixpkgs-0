From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: establish builtins prefix convention for prelude
Date: Mon, 06 Oct 2025 13:56:30 +0000
Message-ID: <449123.c3371805303@nixpkgs.nixlore.dev>
In-Reply-To: <449123@nixpkgs.nixlore.dev>
References: <449123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449123#issuecomment-3371805303
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally, I'd like to avoid introducing trivial style rules that need to be enforced manually by authors and reviews.* [...]
>
> *Of course, with enough effort this _could_ be enforced by a linter. I'm not opposed to discussing what the ideal style should be, assuming there is one; that way someone can go off and implement linting rules for that ideal style.

Agreed.

Implementing this in statix has already been proposed in https://github.com/oppiliappan/statix/issues/140. IIUC, https://github.com/oppiliappan/statix/milestone/1 would allow enforcing this in CI with statix.
