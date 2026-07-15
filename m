From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/systemd-lib: remove optionalAttrs chain
Date: Wed, 15 Jul 2026 05:32:27 +0000
Message-ID: <542083.c4977194568@nixpkgs.nixlore.dev>
In-Reply-To: <542083@nixpkgs.nixlore.dev>
References: <542083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542083#issuecomment-4977194568
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we’re going to need a `lib.optionalAttr` at this point if we want to enshrine this as an idiom beyond core parts of the codebase. The explicit form is really verbose/unintuitive/ugly.
