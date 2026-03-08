From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxPackages.nvidiaPackages.dc_5{3,7}5.fabricmanager: dontFixup
Date: Sun, 08 Mar 2026 13:12:14 +0000
Message-ID: <495862.c4019028592@nixpkgs.nixlore.dev>
In-Reply-To: <495862@nixpkgs.nixlore.dev>
References: <495862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495862#issuecomment-4019028592
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> add @ItsAzM8 to the commit message using Co-Authored-By

You are right! I assume this is the reasone @Aleksanna remove this PR from the merge queue. I added it to these commits:

- `linuxPackages.nvidiaPackages.dc_5{3,7}5.fabricmanager: use a checkPhase for ldd | grep checks`
- `linuxPackages.nvidiaPackages.dc_5{3,7}5.fabricmanager: use versionCheckHook`

> 5 commits seems a bit excessive for this patch,

As for the commit separation, this topic is under (inactive) discussion in #400934, and I hold the opinion that if changes are tangential, and are sensible when detached from other changes, splitting them accordingly is the correct thing to do.
