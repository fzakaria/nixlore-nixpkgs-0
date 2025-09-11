From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spit: init at 0.1
Date: Thu, 11 Sep 2025 12:58:09 +0000
Message-ID: <438953.c3280524437@nixpkgs.nixlore.dev>
In-Reply-To: <438953@nixpkgs.nixlore.dev>
References: <438953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438953#issuecomment-3280524437
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess it should be `platforms = lib.platforms.linux;`...

Looks like it. I assumed there were polyfills for at least BSD, but doesn't look like it *yet*. The Darwin errors are somwhat incredible since `getentropy` is part of POSIX…

Anyways, let's make it Linux only for now.
