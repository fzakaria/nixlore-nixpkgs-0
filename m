From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meshcentral: rewrite with buildNpmPackage
Date: Sun, 29 Mar 2026 14:53:23 +0000
Message-ID: <493026.c4150313961@nixpkgs.nixlore.dev>
In-Reply-To: <493026@nixpkgs.nixlore.dev>
References: <493026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493026#issuecomment-4150313961
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar any reason this is still a draft?

Meshcentral developers and users had a meeting online on Thursday ([see this list of meetings](https://github.com/Ylianst/MeshCentral/wiki/Community-Monthly-Meetings)). I joined this meeting and expressed our concerns regarding them tracking the optional dependencies in the `package-lock.json` file. They were sort of convinced this is the correct thing to do, but there are still some open questions they are not sure about. Hence I'm not expecting anytime soon that they will start tracking the optional dependencies in `package-lock.json`, but I'm optimistic.

Hence I guess we _can_ merge it pretty much as is (I edited the comment near the optional dependencies patch, and rebased upon latest `master`).
