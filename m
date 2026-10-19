From: "pipegalera" <pipegalera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-desktop: fix OAuth sign-in on Linux
Date: Mon, 19 Oct 2026 20:54:58 +0000
Message-ID: <575624.c6277114711@nixpkgs.nixlore.dev>
In-Reply-To: <575624@nixpkgs.nixlore.dev>
References: <575624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575624#issuecomment-6277114711
X-GitHub-Login: pipegalera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, makes sense. I'll open an issue upstream first and link it here.
> 
> Some context: desktop/desktop doesn't officially support Linux, and external PRs there get auto-closed unless they're linked to a help wanted issue, so a fix may take a while or not happen. As far as I can tell, this used to work: the old shiftkey/desktop builds had an equivalent fix for Linux, and we lost it when we switched to building from upstream desktop/desktop source in [984b62c](https://github.com/NixOS/nixpkgs/commit/984b62c475023aec361a5e2f46e3c7d04faaa4fd).
> 
> Would you be open to carrying the patch, with a link to the upstream issue, until upstream fixes it? I've converted this to a draft in the meantime. Thank you.

Nevermind @dtomvan  , the good people at Github are open to a patch upstream. 

Upstream issue: desktop/desktop#23047
Upstream PR: desktop/desktop#23049

I'll keep this as a draft until that's merged, then either switch this to a backport of the upstream commit or close it, whichever you prefer.
