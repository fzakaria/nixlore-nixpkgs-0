From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Sun, 12 Oct 2025 16:39:43 +0000
Message-ID: <445447.c3394870746@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3394870746
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But can't we update it to an `-unstable` version instead?

I could do that, but it and all the involved sub-modules are at most on 3.5 so they will cause the same problem again in the near future. I honestly will  prefer to do this one the easy way, and then make the prs to the repo and its submods, and wait for them to be merged, afterwards I'll bump it `-unstable`.
