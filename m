From: "liamthexpl0rer" <liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libssh2: apply security patches
Date: Mon, 29 Jun 2026 18:32:45 +0000
Message-ID: <533237.c4835755278@nixpkgs.nixlore.dev>
In-Reply-To: <533237@nixpkgs.nixlore.dev>
References: <533237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533237#issuecomment-4835755278
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Closing as it's probably better to wait for an upstream release.

Should we really wait for an upstream release? There are multiple CVEs in version 1.11.1 that have commits already. For CVE-2026-55200 there is an publicly available PoC that puts an unpatched system at risk.

Also good to know if we have a process for such cases to minimize the risk as a workaround until a new release is published. ;)
