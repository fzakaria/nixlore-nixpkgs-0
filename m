From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fetchedMavenDeps
Date: Thu, 26 Nov 2026 02:38:52 +0000
Message-ID: <480108.c7180993880@nixpkgs.nixlore.dev>
In-Reply-To: <480108@nixpkgs.nixlore.dev>
References: <480108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480108#issuecomment-7180993880
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this! It might be worthwhile waiting a few days and trying again with the same package?

I didn't ever figure out what was causing this (my vacation time ran out...), but I think it was nondeterministic over the course of a few days. E.g. locally deterministic.. I would on day 1 get hash A. And then on day 7, I'd rerun my hash mismatch script and hash A would have changed to hash B. Sometimes it would happen on the same day, though.
