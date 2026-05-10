From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balatro-mod-manager: mark broken on aarch64-linux
Date: Sun, 10 May 2026 19:57:08 +0000
Message-ID: <518620.c4416203576@nixpkgs.nixlore.dev>
In-Reply-To: <518620@nixpkgs.nixlore.dev>
References: <518620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518620#issuecomment-4416203576
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like bun doesn't support installing all dependencies no matter their platform. For pnpm we have `--force` which does this for us.

So sadly this FOD only works on one platform at a time.

I think marking it as broken is okay, but perhaps this should be tracked in an issue here and even upstream in Bun?
