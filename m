From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Fri, 26 Dec 2025 21:18:13 +0000
Message-ID: <463029.c3693376879@nixpkgs.nixlore.dev>
In-Reply-To: <463029@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#issuecomment-3693376879
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not obvious to me whether those test failures are 'actual' failures or ofborg instability :/

It is failing on `eval` that almost always mean something is wrong with the PR. ofborg instability doesn't cause errors in the CI (because ofborg errors are generally ignorable).
