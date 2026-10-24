From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ki-ng: init at 0.0.20a; ki: switch to use maintained fork
Date: Sat, 24 Oct 2026 17:24:56 +0000
Message-ID: <575506.r5639127060@nixpkgs.nixlore.dev>
In-Reply-To: <575506@nixpkgs.nixlore.dev>
References: <575506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575506#pullrequestreview-5639127060
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though i trust you in particular, I'm not fully on board opaquely switching to some fork. I'd prefer either the upstream endorsing this fork, or the attrpath being changed to e.g. `ki-ng` with an alias that raises a warning about the `ki` attrpath now pointing to the fork.
