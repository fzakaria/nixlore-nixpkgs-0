From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reevr: init at 1.4.0
Date: Sun, 25 Jan 2026 13:30:44 +0000
Message-ID: <482839.c3796668570@nixpkgs.nixlore.dev>
In-Reply-To: <482839@nixpkgs.nixlore.dev>
References: <482839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482839#issuecomment-3796668570
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mrtnvgr Oh, my bad, I didn't check for existing PR's before I made these, sorry!
> 
> A few questions: for me, none of the standalone versions ran, and when I asked upstream, they said it was [not supported](https://github.com/tiagolr/qdelay/issues/8#issuecomment-3794932919).  (Same error on this plugin by the same maker)
> Did they run for you?
> I guess I was missing:
> ```
>   NIX_LDFLAGS = [
>     "-lX11"
>   ];
>   ```
> 
> Where these lines also for the standalone, cause I didn't seem to need them:
> ```
>     (lib.cmakeFeature "CMAKE_AR" (lib.getExe' stdenv.cc.cc "gcc-ar"))
>     (lib.cmakeFeature "CMAKE_RANLIB" (lib.getExe' stdenv.cc.cc "gcc-ranlib"))
> ```
> 
> Maybe you'd like to do a PR for the more granular build?
> Feel free to add yourself as a maintainer, if you want!

No worries :heart: Yes, the standalone versions ran. I'll update my PRs this week, so the changes can be merged.
