From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pywal16: 3.8.14 -> 3.8.15
Date: Wed, 15 Apr 2026 21:05:01 +0000
Message-ID: <510166.c4255466202@nixpkgs.nixlore.dev>
In-Reply-To: <510166@nixpkgs.nixlore.dev>
References: <510166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510166#issuecomment-4255466202
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, ok, may have time to work on this later today. If I do I'll also merge the optional dependency stuff into the python package. Thank you!

Yes that's one thing to take care of, the top level attr should have the necessary override to include all the optional deps as we do now.

We can merge this PR and take your time reworking the package.
