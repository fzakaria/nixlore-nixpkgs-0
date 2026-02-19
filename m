From: "slice" <slice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper: journalctl spam
Date: Thu, 19 Feb 2026 01:59:30 +0000
Message-ID: <486164.c3924237510@nixpkgs.nixlore.dev>
In-Reply-To: <486164@nixpkgs.nixlore.dev>
References: <486164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486164#issuecomment-3924237510
X-GitHub-Login: slice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zh4ngx @eiis1000 howdy, i'm on the beeper team! unfortunately, at the moment, the desktop app is hardcoded to always log, and the log level isn't trivially adjustable. ("log" here meaning writing to both stdout and the filesystem)

fwiw, blackholing the output to `/dev/null` sounds perfectly OK to me.

if needed, let me know what your ideal solution looks like and i can try championing a patch through that is (hopefully) workable for both sides. no promises though!
