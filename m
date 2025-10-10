From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libretro.{citra,dolphin,thepowdertoy,tic80}: fix build
Date: Fri, 10 Oct 2025 14:25:42 +0000
Message-ID: <450251.c3390455944@nixpkgs.nixlore.dev>
In-Reply-To: <450251@nixpkgs.nixlore.dev>
References: <450251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450251#issuecomment-3390455944
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also considered trying to upstream some changes, but in almost all cases the code is vendored and hasn't been touched for a long time because why would it if it's mature emulator code that builds and works.

Upstream is generally supportive of merging PRs to fix build issues. Maintaining those patches inside the tree is probably a no go because this is also an issue for other distros (for example, I based my fix on Arch Linux package).
