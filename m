From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.104.1 -> 1.105.3
Date: Tue, 12 Aug 2025 08:11:29 +0000
Message-ID: <431613.c3178213363@nixpkgs.nixlore.dev>
In-Reply-To: <431613@nixpkgs.nixlore.dev>
References: <431613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431613#issuecomment-3178213363
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wasn't sure if we had to wait for the queued github actions to complete or not. I'll run the merge command next time then 👍 Thanks

Feel free to run the merge command next time :)

Those remaining checks were for darwin. Since nixpkgs has less darwin runners than what all the PRs demand, usually they are queued for weeks and it's not worth waiting that long. It's much more valuable if someone can test it on darwin,, but usually package updates break all platforms or none for leaf packages
