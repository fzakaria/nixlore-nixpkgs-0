From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Sun, 08 Nov 2026 03:18:49 +0000
Message-ID: <565635.c6716627879@nixpkgs.nixlore.dev>
In-Reply-To: <565635@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#issuecomment-6716627879
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, is that something that works before this PR and fails after? I wouldn't have expected that to change in functionality, at least for when not cross-compiling (and even in that case only when done via buildGoModule). See the zdefaultcc.go for the native case that whispers showed up here: https://github.com/NixOS/nixpkgs/pull/565635#discussion_r4117349567

I will play around with this in a bit and see if I can find anything obviously broken.

(For reference there's also #442368, which proposed providing CC by default via a wrapper, but it was seen as perhaps not a great idea and didn't get much comment.)
