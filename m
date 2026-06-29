From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcre2: modernize a bit
Date: Mon, 29 Jun 2026 14:08:07 +0000
Message-ID: <531821.c4833483644@nixpkgs.nixlore.dev>
In-Reply-To: <531821@nixpkgs.nixlore.dev>
References: <531821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531821#issuecomment-4833483644
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just rebuilding stdenv for this alone doesn't seem worth it right now.

If I understand correctly, the whole point of `staging` is that we _don't_ need to do the mass rebuild for individual PRs. Instead we stage the individual PRs and rebuild `staging` and/or `staging-next` as a whole.

I'm not an authority on staging's best practices, but I'd assume it is still good practice to keep individual PRs focused and single purpose.
