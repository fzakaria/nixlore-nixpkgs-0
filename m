From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: disable C++ bindings for static FreeBSD cross builds
Date: Mon, 02 Feb 2026 14:55:30 +0000
Message-ID: <485688.c3835619887@nixpkgs.nixlore.dev>
In-Reply-To: <485688@nixpkgs.nixlore.dev>
References: <485688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485688#issuecomment-3835619887
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer if we could fix C++ on static FreeBSD in the stdenv instead of working around it being broken. 

I started debugging this and I am confused how dynamic libc++ works in the first place. I'll try to look at it more later, if I have time.
