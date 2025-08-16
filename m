From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: apply patch fixing crash on wayland
Date: Sat, 16 Aug 2025 07:50:25 +0000
Message-ID: <434105.c3193479154@nixpkgs.nixlore.dev>
In-Reply-To: <434105@nixpkgs.nixlore.dev>
References: <434105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434105#issuecomment-3193479154
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked 1.0.2: https://github.com/FreeCAD/FreeCAD/blob/1.0.2/src/Gui/Application.cpp#L2260-L2275
Turns out that patch is not (yet) picked to that release branch. So while https://github.com/NixOS/nixpkgs/pull/431206 will conflict with this PR in git, this indeed looks like the correct (long-ish) term fix. Thank you for looking into this! I'll do one last build and test, but looking good.
