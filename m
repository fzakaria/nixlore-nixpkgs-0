From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tclPackages_9_0.expect: init at 5.45.4
Date: Tue, 17 Feb 2026 03:34:45 +0000
Message-ID: <490930.c3912026955@nixpkgs.nixlore.dev>
In-Reply-To: <490930@nixpkgs.nixlore.dev>
References: <490930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490930#issuecomment-3912026955
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

G'day,

Thanks for the feedback.

I'm certainly happy make a new version that uses options, like https://github.com/NixOS/nixpkgs/pull/433414

Are you concerned all.tcl test has coverage gaps?  If you have concerns about the testing, then coverage should be increased, which should also improve expect even on tcl 8.6.  

I've been hammering expect with tcl 9 via the integration tests here, and it seems to be working well.
https://github.com/randomizedcoder/ssh-tool

LLM? Yes, absolutely.  The LLM helped find and solve each failing test, but LLM wanted to make a million patches, so after some encouragement many common replacements are done via sed.

Kind regards,
Dave

Something pretty impressive - LLM porting kernel patches from 5.x to 6.x: https://youtu.be/xRvi3k8XV8E?si=Z25SSDdI6mOZVapr
