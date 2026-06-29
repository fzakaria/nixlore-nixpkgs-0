From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libssh2: apply security patches
Date: Mon, 29 Jun 2026 18:40:20 +0000
Message-ID: <533237.c4835813498@nixpkgs.nixlore.dev>
In-Reply-To: <533237@nixpkgs.nixlore.dev>
References: <533237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533237#issuecomment-4835813498
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Closing as it's probably better to wait for an upstream release.
> 
> Should we really wait for an upstream release? There are multiple CVEs in version 1.11.1 that have commits already. For [CVE-2026-55200](https://github.com/advisories/GHSA-r8mh-x5qv-7gg2) there is an publicly available PoC that puts an unpatched system at risk.
> 
> Also good to know if we have a process for such cases to minimize the risk as a workaround until a new release is published. ;)

FYI @NixOS/security. I based the decision to close on a quick discussion in https://matrix.to/#/#security-discuss:nixos.org.
