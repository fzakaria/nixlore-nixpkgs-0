From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: 0-nightly-2025-07-27 -> 0-nightly-2025-08-05
Date: Tue, 05 Aug 2025 15:04:25 +0000
Message-ID: <431091.c3155595606@nixpkgs.nixlore.dev>
In-Reply-To: <431091@nixpkgs.nixlore.dev>
References: <431091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431091#issuecomment-3155595606
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm... I think the Ruffle package really _is_ broken on Darwin now. Darn.

Though the solution to it might not be so bad: virtually all of the runtime dependencies (except openh265?) we have set up right now really only apply to Linux. We can probably make them all conditional.
