From: "ubeF" <ubeF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitea-actions-runner: fails to register runner
Date: Sun, 13 Sep 2026 20:28:04 +0000
Message-ID: <560912.c5655908284@nixpkgs.nixlore.dev>
In-Reply-To: <560912@nixpkgs.nixlore.dev>
References: <560912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560912#issuecomment-5655908284
X-GitHub-Login: ubeF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@ubeF](https://github.com/ubeF) Could you check if the Forgejo instance that you are trying to connnect to is running v15 and up? I am having the same issue and it is because Forgejo changed their registration flow to require the Token + UUID, which the Forgejo package in nixpkgs does not yet support it seems.
> 
> The current workaround is to generate one of the deprecated registration tokens in your Forgejo instance, or to hack the pre-configured yaml file onto your runner machine, so it contains both, the token and the uuid.

Yes, I'm running v15.0.6. That explains the issue
