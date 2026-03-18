From: "Awakened-Redstone" <Awakened-Redstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Wed, 18 Mar 2026 14:41:12 +0000
Message-ID: <485812.c4083071980@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4083071980
X-GitHub-Login: Awakened-Redstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Eveeifyeve is the error you got consistent?
I'm confused on it as the only message it gives is `g++: fatal error: Killed signal terminated program cc1plus`, which seem to indicate cc1plus received a `SIGKILL` during the compilation. It is unclear to me why that happened.
