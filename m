From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.playlist-dir-conf: init at 0-unstable-2026-04-02
Date: Fri, 03 Apr 2026 09:32:55 +0000
Message-ID: <506144.r4055018399@nixpkgs.nixlore.dev>
In-Reply-To: <506144@nixpkgs.nixlore.dev>
References: <506144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506144#pullrequestreview-4055018399
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff looks good to me, but you should squash all the changes into 2 commits:
One, where you add yourself as a maintainer and one, where you initialize the package.
(This should also fix the failed test, where you didn't use the correct commit message scheme.)

The only problem I see is that we usually try to avoid adding niche packages to nixpkgs.
Your repo is less than a day old, has less than 10 lines of code and doesn't seem to have any users except of you.

If you squash those commits, I will approve the changes and leave it up to a commiter whether they want to merge it or not.
(I don't have anything against it per se.)

Have a great day!
