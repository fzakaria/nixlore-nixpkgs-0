From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ed-odyssey-materials-helper: 3.7.0 -> 3.13.11
Date: Thu, 23 Jul 2026 19:43:15 +0000
Message-ID: <539010.c5062622398@nixpkgs.nixlore.dev>
In-Reply-To: <539010@nixpkgs.nixlore.dev>
References: <539010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539010#issuecomment-5062622398
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch @DeeUnderscore. We can (unfortunately) be pretty certain that anything broken due to missing secrets won't work when building from source by design.

I'll add that patch and update this to the latest version.
