From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: switch default to ffmpeg_8
Date: Fri, 24 Oct 2025 22:15:35 +0000
Message-ID: <450436.c3445085010@nixpkgs.nixlore.dev>
In-Reply-To: <450436@nixpkgs.nixlore.dev>
References: <450436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450436#issuecomment-3445085010
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we patch qtwebengine? It should generally not be too invasive.

Probably can drop that pin did the testing with qtwebengine 6.9.2 which from looking at the build files from arch linux had an incompatible Chromium version, but the current version should work fine with ffmpeg_8, but don't have the cpu power to check that really fast. qtwebengine takes a few hours for me to build.
