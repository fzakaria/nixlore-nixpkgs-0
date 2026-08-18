From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naps2: set target framework to net10.0
Date: Tue, 18 Aug 2026 19:56:02 +0000
Message-ID: <554019.c5333323682@nixpkgs.nixlore.dev>
In-Reply-To: <554019@nixpkgs.nixlore.dev>
References: <554019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554019#issuecomment-5333323682
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a PR where this update to .NET is happening that shows the breakage?

> This will stop the package from breaking when dotnet is updated

I looked on Hydra at the most recent build of NAPS2 on the NixOS unstable channel and I did not see a failure reported. Staging-next also looks okay, but the aarch-64 job was cancelled.
