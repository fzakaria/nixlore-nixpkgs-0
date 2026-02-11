From: "HritwikSinghal" <HritwikSinghal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebrowser: 2.55.0 -> 2.57.1 [CVE]
Date: Wed, 11 Feb 2026 09:41:07 +0000
Message-ID: <489366.c3883312819@nixpkgs.nixlore.dev>
In-Reply-To: <489366@nixpkgs.nixlore.dev>
References: <489366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489366#issuecomment-3883312819
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

package build is failing on `x86-64-darwin`, we don't support it officially for now and build passing on it has never been a merge criteria in the past.

Will look into the logs later to fix it, for now we can move ahead.
