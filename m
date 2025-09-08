From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: respect separateDebugInfo setting
Date: Mon, 08 Sep 2025 17:15:52 +0000
Message-ID: <433122.c3267215819@nixpkgs.nixlore.dev>
In-Reply-To: <433122@nixpkgs.nixlore.dev>
References: <433122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433122#issuecomment-3267215819
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think the reason this feels wrong to me is that separateDebugInfo shouldn't change anything outside of the debug output — you should get basically the same executables in the other outputs. If we start telling build systems about it, I think it's quite likely to start affecting other things.
> 
> In that case, could we introduce a separate attribute that results in `separateDebugInfo = true` _and_ `cmakeBuildType = "RelWithDebInfo";` (or whichever other attributes need to be set for the build system)?

Yes, and it should also be set by `enableDebugging`.
