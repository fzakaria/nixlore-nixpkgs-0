From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mozc: replace UT merger and update dictionaries
Date: Mon, 26 Oct 2026 08:51:20 +0000
Message-ID: <570751.c6411985050@nixpkgs.nixlore.dev>
In-Reply-To: <570751@nixpkgs.nixlore.dev>
References: <570751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570751#issuecomment-6411985050
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I replaced the packaging to use the upstream script with a patch to use the local pinned dictionary data. This should solve the licensing issue.
The previous implementation used the merge-ut-dictionaries package to produce a dictionary text file, but now it is just a script and is run in the mozc package.
