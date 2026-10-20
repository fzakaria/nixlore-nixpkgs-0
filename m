From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet: October 2026 SDK channel updates (8.0, 9.0, 10.0, 11.0)
Date: Tue, 20 Oct 2026 17:00:42 +0000
Message-ID: <574338.c6296451381@nixpkgs.nixlore.dev>
In-Reply-To: <574338@nixpkgs.nixlore.dev>
References: <574338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574338#issuecomment-6296451381
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I usually do:

```
nix-shell --pure ./maintainers/scripts/update.nix --argstr path dotnetCorePackages --argstr commit true --argstr keep-going true --argstr skip-prompt true
```

Did you do something similar?  It's supposed to fail if `fetch-deps` fails, but maybe there's a bug.

In any case the changes look good now.  I'll kick off a nixpkgs-review on my linux machine and the community darwin builder.
