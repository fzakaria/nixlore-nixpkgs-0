From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: fix voice mode missing library
Date: Mon, 11 May 2026 09:41:05 +0000
Message-ID: <518968.c4419360669@nixpkgs.nixlore.dev>
In-Reply-To: <518968@nixpkgs.nixlore.dev>
References: <518968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518968#issuecomment-4419360669
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you try it out and check if it works for you?

Yes, that fix also works. I missed the different host platform implementation specifics and didn't think to implement them but if it's not required on Darwin then it's probably better as part of a linux guarded implementation
