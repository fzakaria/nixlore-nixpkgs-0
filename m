From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: 0.9.1 -> 0.9.9
Date: Sun, 04 Oct 2026 07:49:24 +0000
Message-ID: <563589.c5977841655@nixpkgs.nixlore.dev>
In-Reply-To: <563589@nixpkgs.nixlore.dev>
References: <563589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563589#issuecomment-5977841655
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtomvan Thanks a lot for noticing that. The `PostPatch` has been removed and it has been fixed upstream, but we need `libdex` to be updated first to release this update because without the latest `libdex` it does not build, so that is why I am leaving the blocked status for now. I have tested it with the latest `libdex` locally and it does fully build and work.

So this needs to be merged first: https://github.com/NixOS/nixpkgs/pull/559510
