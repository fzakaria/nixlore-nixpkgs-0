From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl3: 3.2.20 -> 3.2.22; disable runtime library loading
Date: Tue, 02 Sep 2025 20:20:27 +0000
Message-ID: <439652.r3177988553@nixpkgs.nixlore.dev>
In-Reply-To: <439652@nixpkgs.nixlore.dev>
References: <439652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439652#pullrequestreview-3177988553
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- `passthru.tests` pass on `x86_64-linux`
- renderdoc now actually *works*
- the tests in `$installedTests` work, including dbus and zenity calls
- builds on `aarch64-darwin`
- actual games work (tested `widelands` on `x86_64-linux`

However, on `aarch64-darwin`, two things broke:
- `sdl3-imgage` now has test fails
- `dosbox` fails to build due to linker errors

Not sure how relevant / blocking these issues are. Imo not very bad, but maybe worth looking into (and enough for me to not feel confident immediately hitting the merge button without another set of eyes)

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
