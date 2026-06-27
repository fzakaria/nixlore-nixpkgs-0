From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_8, pnpm_9: mark insecure
Date: Sat, 27 Jun 2026 05:39:33 +0000
Message-ID: <535905.c4815424907@nixpkgs.nixlore.dev>
In-Reply-To: <535905@nixpkgs.nixlore.dev>
References: <535905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535905#issuecomment-4815424907
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should probably use an override to mark the package insecure but to not break all the applications that are using it via vendoring as broken when backporting this.

I'll leave that to their maintainers who haven't reacted to https://github.com/NixOS/nixpkgs/issues/529285 or https://github.com/NixOS/nixpkgs/issues/529286 in 3 weeks.

EDIT: I also think this is a good opportunity for figuring out which packages aren't used or maintained anyway and drop them rather then keep wasting time fixing them every so often.
