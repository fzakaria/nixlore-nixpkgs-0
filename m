From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix misnamed "tier1TargetPlatforms"
Date: Sun, 31 Aug 2025 16:01:04 +0000
Message-ID: <438589.c3240240469@nixpkgs.nixlore.dev>
In-Reply-To: <438589@nixpkgs.nixlore.dev>
References: <438589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438589#issuecomment-3240240469
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`targetPlatforms` seems like a good name for that one to me? `targetPlatforms` and `hostPlatforms` makes sense, and the latter is inevitably a subset of the former because the compiler is written in Rust. But I’m okay with this name too, it was just a thought.
