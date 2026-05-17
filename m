From: "ibbem" <ibbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pass-git-helper: 4.1.0 -> 4.3.0
Date: Sun, 17 May 2026 17:52:38 +0000
Message-ID: <521275.c4471930381@nixpkgs.nixlore.dev>
In-Reply-To: <521275@nixpkgs.nixlore.dev>
References: <521275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521275#issuecomment-4471930381
X-GitHub-Login: ibbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I didn't know that variable assignment skips word splitting. Thanks for that knowledge. I'll keep going to escape all variable substitutions anyways because I just got bitten once too often by word splitting. 😅

The documentation that you linked also mentions `writableTmpDirAsHomeHook` which sounds preferable because it clearly communicates the intend without any special syntax. So I added this hook instead.
