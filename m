From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] scipopt-gcg: 372 -> 372-unstable-2025-10-11, scipopt-scip: 9.2.3 -> 9.2.4, scipopt-papilo: 2.4.3 -> 2.4.4, scipopt-{soplex, ug, zimpl}: update scipVersion
Date: Sat, 01 Nov 2025 15:29:46 +0000
Message-ID: <455397.c3476462910@nixpkgs.nixlore.dev>
In-Reply-To: <455397@nixpkgs.nixlore.dev>
References: <455397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455397#issuecomment-3476462910
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Great observation, while almost all of them only use the scipVersion for meta changelog and reference, scipopt-ug does fetch its source from scipoptsuite, and that used scipVersion. Weirdly, it did not fail before.

I went through all the hashes to double check and applied the one for scipopt-ug that changed. Thank you!
