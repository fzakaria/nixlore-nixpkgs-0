From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-mcp: fix readonly profile destination
Date: Sat, 30 May 2026 12:11:23 +0000
Message-ID: <525695.c4582780348@nixpkgs.nixlore.dev>
In-Reply-To: <525695@nixpkgs.nixlore.dev>
References: <525695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525695#issuecomment-4582780348
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you should just restore this line in the wrapper https://github.com/NixOS/nixpkgs/commit/7cc8a6b08a51d3fd23b9c4fd2493e7e888e88507#diff-cbef874c9961078638cf55b7fca92790722964580fec608f68ebb93f7c458c7dL32
Looks like I incrrectly removed it because mcp was working without it on my local setup for some reason.
