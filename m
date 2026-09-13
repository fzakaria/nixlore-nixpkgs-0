From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Sun, 13 Sep 2026 12:52:03 +0000
Message-ID: <552662.c5653379045@nixpkgs.nixlore.dev>
In-Reply-To: <552662@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#issuecomment-5653379045
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've had a change of heart here: I'd prefer to hear from the security people first to have this blessed - and revert to the old behaviour for now. Allowing it later is a matter of trivially shuffling some if-statements around and I'd rather decouple that from the change I was actually aiming for here.
>
> The story around impureEnvVars is also not great with arbitrary sites.

@SFrijters Would you prefer to merge this PR now (and perhaps open another for the custom-site change) or wait longer?
