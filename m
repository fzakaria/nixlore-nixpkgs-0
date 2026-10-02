From: "NonsensicalNickname" <NonsensicalNickname@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gforth: drop modified swig dependency
Date: Fri, 02 Oct 2026 03:33:22 +0000
Message-ID: <568904.c5945117227@nixpkgs.nixlore.dev>
In-Reply-To: <568904@nixpkgs.nixlore.dev>
References: <568904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568904#issuecomment-5945117227
X-GitHub-Login: NonsensicalNickname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this safe? Why was this swig fork added in the first place?

Sorry, yesterday I assumed that the upstream SWIG had a Forth module? Not sure why, anyway fixing the current gforth build issues seems to just be a matter of fixing an environment variable in the swig override. 

See: https://github.com/NixOS/nixpkgs/pull/569276
