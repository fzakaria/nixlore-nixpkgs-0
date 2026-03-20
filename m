From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ddgs: 9.10.0 -> 9.11.4; primp: re-init at 1.1.3
Date: Fri, 20 Mar 2026 00:30:20 +0000
Message-ID: <496738.c4094593401@nixpkgs.nixlore.dev>
In-Reply-To: <496738@nixpkgs.nixlore.dev>
References: <496738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496738#issuecomment-4094593401
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, the build is succeeding for `ddgs` & `primp` on all the platforms, and all the package that depends on those are building for `x86-64_linux`. Although, `smolagents` is failing on macos. I'll investigate why, but as I don't own a macos machine I am not sure what to do.
