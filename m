From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovito: add wrapGAppsHook3 to nativeBuildInputs
Date: Tue, 07 Apr 2026 11:38:12 +0000
Message-ID: <507382.c4198668814@nixpkgs.nixlore.dev>
In-Reply-To: <507382@nixpkgs.nixlore.dev>
References: <507382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507382#issuecomment-4198668814
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think we should hold back on this one as https://github.com/NixOS/nixpkgs/pull/507455 is likely to be merged in the very near future ...

I don't know what is the procedure to merge something like #507455 and how long it would take, or how long it takes for `staging` to be merged into `master` afterwards.

So my personal opinion would be: #507455 shouldn't block this or similar PRs, if they can deliver fixes to the users quicker; it should be relatively easy to track down these commits/PRs to revert in the future when the time comes.
