From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-cli: re-add server
Date: Fri, 14 Aug 2026 14:54:36 +0000
Message-ID: <552347.c5294734547@nixpkgs.nixlore.dev>
In-Reply-To: <552347@nixpkgs.nixlore.dev>
References: <552347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552347#issuecomment-5294734547
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM!

I like the idea of exposing the features as overrides.

I agree with @ginkogruen that there isn't a convincing use case for `cook-cli-minimal`. I built and compared the binary sizes for `cook-cli` (25 MB) and `cook-cli-minimal` (11MB). So it does reduce the binary size by quite a bit, over 50% reduction. But in absolute terms a 14MB reduction is negligible compared to the size of your system closure or the container images you are pulling in CI. Let people build a minimal version with the feature overrides if they want.
