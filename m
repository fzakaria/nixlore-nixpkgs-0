From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ki-ng: init at 0.0.20a; ki: switch to use maintained fork
Date: Sat, 24 Oct 2026 20:12:53 +0000
Message-ID: <575506.c6389002903@nixpkgs.nixlore.dev>
In-Reply-To: <575506@nixpkgs.nixlore.dev>
References: <575506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575506#issuecomment-6389002903
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds 

> Even though i trust you in particular, I'm not fully on board opaquely switching to some fork. I'd prefer either the upstream endorsing this fork

That's totally fair and in retrospect this is what I should have started with. As such, I've opened [this issue](https://github.com/langfield/ki/issues/180) to discuss the maintenance future with upstream.

> or the attrpath being changed to e.g. `ki-ng` with an alias that raises a warning about the ki attrpath now pointing to the fork.

I like this idea. And actually, we can keep `ki` as it currently is and add the fork as a new `ki-ng` package. If upstream endorses the fork, we can alias `ki` to `ki-ng` with a warning as you suggested. Or, if upstream lives on again (either by me co-maintaining it or as a community fork), then we remove the new package. WDYT?
