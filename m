From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/systemd-lib: remove optionalAttrs chain
Date: Mon, 27 Jul 2026 19:31:44 +0000
Message-ID: <542083.c5095864672@nixpkgs.nixlore.dev>
In-Reply-To: <542083@nixpkgs.nixlore.dev>
References: <542083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542083#issuecomment-5095864672
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we’re going to need a `lib.optionalAttr` at this point if we want to enshrine this as an idiom beyond core parts of the codebase. The explicit form is really verbose/unintuitive/ugly.

You mean [`lib.optionalDrvAttr`](https://noogle.dev/f/lib/optionalDrvAttr/) which does *exactly* this?
