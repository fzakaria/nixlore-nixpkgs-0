From: "metakunt" <metakunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshell 0.0.36 -> 0.0.116
Date: Mon, 31 Aug 2026 09:28:30 +0000
Message-ID: <558109.c5476414832@nixpkgs.nixlore.dev>
In-Reply-To: <558109@nixpkgs.nixlore.dev>
References: <558109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558109#issuecomment-5476414832
X-GitHub-Login: metakunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And yes, the new `openshell-server` drags in flaky tests, but i think we can get around this by using `writableTmpDirAsHomeHook` (`nativeCheckInputs`).
> 
> Your commit also need some changes:
> 
>     * changes on `maintainer-list.nix` should be on it's own separate commit
> 
>     * please squash your commit so theres bump, add maintainer to `maintainer-list.nix`, add yourself to this package's maintainer list commits.
> 
>     * Also your git identity seems to not linked to your github profile?

I have kept the changes to the minimum now so that it can run. Removed the systemd service as the upstream service is not good. Likely configuration in home-manager will be better.

I've also removed myself as a maintainer for now. I will do that in a separate PR if that's fine as I don't want to block the package.

Not sure about the github misconfiguration. I've never had any issues with my workflow so far.
