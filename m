From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] tbb: tbb_2020 -> tbb_2022; tbb_2020: drop; onetbb: rename from `tbb_2022`
Date: Mon, 15 Sep 2025 16:07:20 +0000
Message-ID: <442977.c3292921743@nixpkgs.nixlore.dev>
In-Reply-To: <442977@nixpkgs.nixlore.dev>
References: <442977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442977#issuecomment-3292921743
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good luck with your PhD! For what it’s worth, Embree 2 can be [built with an internal tasking library](https://github.com/RenderKit/embree/blob/v2.17.7/CMakeLists.txt#L136-L154); I don’t know how performance would compare or if any functionality would suffer, but that would presumably at least cut the dependency on `tbb_2020`. So if you want to keep carrying `python3Packages.embreex` then that may be an option; my instinct is just to drop old versions of things when they don’t seem load‐bearing and are downstream of another old version. I’ll leave the drop in here for now, but I’m happy to try a build with that set if it’d avoid delaying your PhD 😅

Rebased for conflicts, also.
