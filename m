From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Start phasing out Gradle 8 due to anticipated deprecation
Date: Sun, 30 Aug 2026 12:53:00 +0000
Message-ID: <557905.c5468800213@nixpkgs.nixlore.dev>
In-Reply-To: <557905@nixpkgs.nixlore.dev>
References: <557905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557905#issuecomment-5468800213
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `shattered-pixel-dungeon`: Only itself supports Gradle 9, all other forks doesn't build with Gradle 9, all failing with:
```
FAILURE: Build failed with an exception.

* Where:
Build file '/build/source/core/build.gradle' line: 4

* What went wrong:
A problem occurred evaluating project ':core'.
> Could not set unknown property 'targetCompatibility' for project ':core' of type org.gradle.api.Project.
```

These likely requires https://github.com/00-Evan/shattered-pixel-dungeon/commit/949cf8e71ebf4475d0c4e6f5cd352977e934f184

On Forks:

* `experienced-pixel-dungeon`: Archived upstream on 2024-09-29
* `shorter-pixel-dungeon`: Requires updating

---

* `gpx-animator`: Upstream moved to Gradle 9
