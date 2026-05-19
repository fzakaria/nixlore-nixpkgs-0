From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shapez-ce: init at 0-unstable-2026-10-16
Date: Tue, 19 May 2026 05:20:19 +0000
Message-ID: <436202.r4315996994@nixpkgs.nixlore.dev>
In-Reply-To: <436202@nixpkgs.nixlore.dev>
References: <436202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436202#pullrequestreview-4315996994
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This builds and works fine, more smoothly than I expected.
Sorry for sitting on this review, I had seen the PR and kept putting it off.

The only Nitpick would be to consider binding mainProgram outside meta and reusing it in the wrapper, desktop item, and meta.mainProgram, instead of reading it from finalAttrs.meta in the build/install logic.

Apart from that this LGTM

Reviewed-by: iamanaws <iamanaws@users.noreply.github.com>
