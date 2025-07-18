From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.jdk*: Update Jetbrains Java Runtime packages
Date: Fri, 18 Jul 2025 18:05:14 +0000
Message-ID: <426285.c3090261299@nixpkgs.nixlore.dev>
In-Reply-To: <426285@nixpkgs.nixlore.dev>
References: <426285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426285#issuecomment-3090261299
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! I can confirm that PyCharm works correctly (x86_64-linux) , including markdown, jupyter cells and the cursor theme.
> 
> Edit: A segfault happened while checking a Jupyter file. Previous success was due to caching? At this point I think it's an unrelated issue, but it would be better if other users could confirm or deny this.

Honestly no idea. I'd blame this on JCEF, but to be fair, I think we're also mixing a combination of JCEF and JBR that is not how upstream combines the versions.

It would be interesting to see the `/home/user/java_error_in_pycharm_10036.log` file mentioned in the crash report, it should contain more information on whats going on
