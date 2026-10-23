From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 155.0.8059.84 -> 156.0.8078.47
Date: Fri, 23 Oct 2026 15:29:18 +0000
Message-ID: <576960.c6368471433@nixpkgs.nixlore.dev>
In-Reply-To: <576960@nixpkgs.nixlore.dev>
References: <576960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576960#issuecomment-6368471433
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not expect this service degradation to last that long. What's your prefered way to go about this @vcunat?

I could commit a hotfix that redirects these two affected tarballs to `fetchgit` instead.

We could also just sit this out and wait for upstream to respond.

Or you could work around this out of tree, which would spare us some churn and evals, by temporarily setting the above mentioned `NIX_CURL_FLAGS` on one of the builder.
