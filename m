From: "pipegalera" <pipegalera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-desktop: fix OAuth sign-in on Linux
Date: Mon, 19 Oct 2026 10:01:09 +0000
Message-ID: <575624.c6264631532@nixpkgs.nixlore.dev>
In-Reply-To: <575624@nixpkgs.nixlore.dev>
References: <575624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575624#issuecomment-6264631532
X-GitHub-Login: pipegalera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, makes sense. I'll open an issue upstream first and link it here.

Some context: desktop/desktop doesn't officially support Linux, and external PRs there get auto-closed unless they're linked to a help wanted issue, so a fix may take a while or not happen. As far as I can tell, this used to work: the old shiftkey/desktop builds had an equivalent fix for Linux, and we lost it when we switched to building from upstream desktop/desktop source in 984b62c47502.

Would you be open to carrying the patch, with a link to the upstream issue, until upstream fixes it? I've converted this to a draft in the meantime. Thank you.
