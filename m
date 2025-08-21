From: "mikedlr" <mikedlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd/firefox: NixOS is bad at handling various memory overload situations; should be fixed in firefox, systemd and maybe other browsers; upstream bugs apply.
Date: Thu, 21 Aug 2025 16:36:03 +0000
Message-ID: <435587.c3211330039@nixpkgs.nixlore.dev>
In-Reply-To: <435587@nixpkgs.nixlore.dev>
References: <435587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435587#issuecomment-3211330039
X-GitHub-Login: mikedlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran similar tests a while ago using earlyoom. Almost all of the time that successfully avoid deadlocks and helpfully killed more or less correct firefox processes. Some of the time, however, it killed random other (sometimes important) processes, particularly when doing something where I started some big batch process like a compilation or syntax check or similar. 

I have not tried earlyoom on this system, but I don't want to be running both earlyoom and systemd-oom and have them tripping over each other.
