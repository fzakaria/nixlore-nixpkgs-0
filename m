From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: rust: Make rustcTargetSpec the primary entrypoint
Date: Wed, 01 Oct 2025 07:46:22 +0000
Message-ID: <446668.r3287954353@nixpkgs.nixlore.dev>
In-Reply-To: <446668@nixpkgs.nixlore.dev>
References: <446668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446668#pullrequestreview-3287954353
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Makes sense to me.  The diff is a bit difficult to read indeed (even with whitespace disabled) so I'm not totally confident in all the subtleties but I didn't notice anything immediately wrong.

@Ericson2314, do you have any feelings on this part?

> The reason I believe that rust.platform couldn't work is because we cannot create directories with builtins.toFile. I do not believe that the old toFile approach is worth preserving - if you're doing custom Rust targets, you most likely have a JSON target specification anyway. It would be easier to use that.

Reviewed-by: alyssais <alyssais@users.noreply.github.com>
