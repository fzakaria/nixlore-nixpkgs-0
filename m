From: "ndarilek" <ndarilek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: 1.54.0 -> 1.56.1
Date: Tue, 09 Dec 2025 15:58:30 +0000
Message-ID: <460313.c3633015473@nixpkgs.nixlore.dev>
In-Reply-To: <460313@nixpkgs.nixlore.dev>
References: <460313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460313#issuecomment-3633015473
X-GitHub-Login: ndarilek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, might be a few days though. I'm running it from the PR, but the
changes are in a devshell in a repo that's mid-refactor, I haven't
committed yet, and am hesitant to experiment until the refactor is done.
I'll try streamlining the setup as soon as that's done, though, and will
either report back here if this PR is still open or will open a new issue.

On 12/9/25 10:32 AM, Konstantin Alekseev wrote:
> *kalekseev* left a comment (NixOS/nixpkgs#460313)
> <https://github.com/NixOS/nixpkgs/pull/460313#issuecomment-3632883352>
>
> @ndarilek <https://github.com/ndarilek> are you using the version from
> this pr in your flake setup? If so can you run it with
> PLAYWRIGHT_MCP_USER_DATA_DIR env variable set to some persistent
> directory? I think it might solve your problem with session
> persistency. Overall I just made MCP package to work for simple
> queries like "check the weather on that website" so it defenitely
> might not work properly for your use cases and that need to be fixed.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/460313#issuecomment-3632883352>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAAAJFGK3FFXBGDI5VQRMN34A3TRZAVCNFSM6AAAAACLUU37FGVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZTMMZSHA4DGMZVGI>.
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
