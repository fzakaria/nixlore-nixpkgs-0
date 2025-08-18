From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at-spi2-core: fix systemdLibs dependency
Date: Mon, 18 Aug 2025 10:22:49 +0000
Message-ID: <433749.c3196073195@nixpkgs.nixlore.dev>
In-Reply-To: <433749@nixpkgs.nixlore.dev>
References: <433749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433749#issuecomment-3196073195
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, the pull_request target part should just not play any role in "required status checks".

There are probably exceptions to that?

> And it should just not be run at all.

You mean that branch switching should be done differently?

> When a job times out with the timelimit we set for each job, it will appear as cancelled. <…> This was barely visible at all, so the current "red" reporting is much better, because these cases need to be hard fails.

Wait what? Timeouts on staging need to be hard fails? When?
