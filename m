From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule: publish is unconditional even when multitargeting
Date: Sun, 23 Nov 2025 00:38:41 +0000
Message-ID: <464128.c3567227666@nixpkgs.nixlore.dev>
In-Reply-To: <464128@nixpkgs.nixlore.dev>
References: <464128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464128#issuecomment-3567227666
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a change I've been sitting on that adds a `dontPublish`.  Do you think that would be sufficient?  We could even enable it by default when `packNuget`, but that's more of a breaking change and maybe unintuitive.
