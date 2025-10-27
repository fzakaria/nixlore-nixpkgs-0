From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed-odyssey-materials-helper: fix broken features by extracting details from upstream build
Date: Mon, 27 Oct 2025 08:08:16 +0000
Message-ID: <453530.c3449980744@nixpkgs.nixlore.dev>
In-Reply-To: <453530@nixpkgs.nixlore.dev>
References: <453530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453530#issuecomment-3449980744
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, (likely after seeing this), the next version has made the upstream binaries very non-free, see https://github.com/jixxed/ed-odyssey-materials-helper/releases/tag/3.0.8 and https://github.com/jixxed/ed-odyssey-materials-helper/blob/3.0.8/EULA.MD which prohibits extracting data from the binaries.

That means this package will always be slightly broken, unless we switch to just using the binary releases (which also has problems, e.g. https://github.com/NixOS/nixpkgs/pull/389035#issuecomment-2752432416)

I'm closing this PR.
