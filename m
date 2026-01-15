From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbhydra2: 8.1.2 -> 8.2.2
Date: Thu, 15 Jan 2026 00:38:50 +0000
Message-ID: <478821.c3752339200@nixpkgs.nixlore.dev>
In-Reply-To: <478821@nixpkgs.nixlore.dev>
References: <478821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478821#issuecomment-3752339200
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @DieracDelta If I interpret that correctly, only the package itself is not reproducible, right?

Yes, that's also my understanding. It's just the package itself whose output is nondeterministic. srcbot's error message is misleading -- I need to fix that! +1 diffoscope is a good idea, I'll have a look with that when some time frees up.

Context: I ran srcbot again to confirm that the fetchedMavenDeps didn't return a mismatched hash. (I forgot to do `--dry-run`, hence the spammy output. Sorry for the noise!) I had run into another case of this with gol, and I was looking for more examples to put in #480108.
