From: "flaviut" <flaviut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.jdk: Wrong popup positions with 25.0.2-b432.48
Date: Tue, 29 Sep 2026 22:23:02 +0000
Message-ID: <530364.c5900234609@nixpkgs.nixlore.dev>
In-Reply-To: <530364@nixpkgs.nixlore.dev>
References: <530364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530364#issuecomment-5900234609
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly enough, I'm seeing this exact same problem in the opposite direction. I'm using NixOS 26.05, and JBR `b329.72` renders the tooltip in the wrong position. However, upgrading to the latest JBR `b508.16` renders things correctly.

My suspicion is that https://github.com/JetBrains/JetBrainsRuntime/commit/a7a2d6eeb9025332cf2914316e34c76b83fa7905 fixed it, but I haven't done a full bisect to confirm.
