From: "NotLebedev" <NotLebedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.jdk: Wrong popup positions with 25.0.2-b432.48
Date: Mon, 22 Jun 2026 15:01:36 +0000
Message-ID: <530364.c4769700087@nixpkgs.nixlore.dev>
In-Reply-To: <530364@nixpkgs.nixlore.dev>
References: <530364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530364#issuecomment-4769700087
X-GitHub-Login: NotLebedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you try if [#533973](https://github.com/NixOS/nixpkgs/pull/533973) fixes the issue? I'm traveling these days and don't have a GUI environment to test this

First I'm sorry. I made a mistake when cross-referencing changelogs in jbr repository. This issue is not fixed upstream. Relevant youtraсk issue is https://youtrack.jetbrains.com/issue/JBR-10424/Wayland-Subwindows-spawn-in-incorrect-locations and it is still open at the time of writing,

Second I tested your MR and it works fine. But it does not fix the issue (because it is not fixed upstream).

https://github.com/user-attachments/assets/bf27f5ac-e4d1-4052-b03a-1876cbb4eaab
