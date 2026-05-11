From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Mon, 11 May 2026 18:26:03 +0000
Message-ID: <502031.c4423594174@nixpkgs.nixlore.dev>
In-Reply-To: <502031@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#issuecomment-4423594174
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I dropped the overrideScope entirely and applied robusta-dev/krr#512 as a patch instead, so the django and yarl workarounds are gone.
