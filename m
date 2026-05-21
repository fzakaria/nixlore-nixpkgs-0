From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave-origin: init at 1.91.157
Date: Thu, 21 May 2026 03:36:32 +0000
Message-ID: <511131.c4504552254@nixpkgs.nixlore.dev>
In-Reply-To: <511131@nixpkgs.nixlore.dev>
References: <511131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511131#issuecomment-4504552254
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could maintainers clarify the preferred path here?

I'm trying to predict what it will look like when Brave-Origin stabilizes.

I find it extremely likely that the two browser editions will update in lockstep with each-other, and will have very minimal differences packaging-wise. So I think, chances are that combining the packages (as in https://github.com/NixOS/nixpkgs/pull/513143) will probably pay off.

I'll probably have to give that PR a good long look as well. I've been putting it off because I haven't figured out yet how I feel about including all the beta and nightly stuff permanently.
