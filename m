From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/cli: add toCommandLineString and toCommandLineStringGNU functions
Date: Wed, 04 Mar 2026 13:23:32 +0000
Message-ID: <494876.c3997527891@nixpkgs.nixlore.dev>
In-Reply-To: <494876@nixpkgs.nixlore.dev>
References: <494876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494876#issuecomment-3997527891
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do not need `toString` wrappers, especially not when you'd implicitly toString them anyway when interpolating.

Shell escape wrappers I can kind of see because those are the ones we need in 90% of cases. It's the non-escaped variants that aren't used very much and could be considered superflous but it makes sense from a technological PoV to have the raw format accessible.
