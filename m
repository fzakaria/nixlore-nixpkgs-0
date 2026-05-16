From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libarcus: fix build for GCC 15
Date: Sat, 16 May 2026 14:59:03 +0000
Message-ID: <520442.c4467197444@nixpkgs.nixlore.dev>
In-Reply-To: <520442@nixpkgs.nixlore.dev>
References: <520442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520442#issuecomment-4467197444
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thunze given that the only maintainer for this package and its transitive dependents was removed almost a year ago in #429059, do you think it may make more sense to just drop them like in #520610?

Yeah, that's probably fine. Cura 4.13.1 is from January 2022 and hasn't been updated since, so I'd argue it's effectively unmaintained. All of the relevant packages have been broken for a while. There's cura-appimage as an alternative, which is maintained.
