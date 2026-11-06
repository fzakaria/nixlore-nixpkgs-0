From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_9.vmr: fix aarch64-linux build issue
Date: Fri, 06 Nov 2026 13:45:14 +0000
Message-ID: <583766.c6686274392@nixpkgs.nixlore.dev>
In-Reply-To: <583766@nixpkgs.nixlore.dev>
References: <583766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583766#issuecomment-6686274392
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>       # fixes 'error : Object reference not set to an instance of an object.' when building MSBuildLocator.proj

I don't see this error anywhere in the log you linked.

I actually don't see any obvious reason for the failure:

```
fixupPhase completed in 2 minutes 35 seconds
```

What's your understanding of what's going wrong and why this patch fixes it?
