From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: 5.5 -> 5.5-unstable-2026-01-20
Date: Thu, 22 Jan 2026 07:17:15 +0000
Message-ID: <482548.c3782905288@nixpkgs.nixlore.dev>
In-Reply-To: <482548@nixpkgs.nixlore.dev>
References: <482548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482548#issuecomment-3782905288
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't all vulnerability fixes be backported? I've seen much more minor things that were.

It would seem so, according to [the documentation](https://github.com/NixOS/nixpkgs/blob/5ec3546a11077fb67f9649eac28dbd2ef8e99f2e/pkgs/README.md#triaging-and-fixing):

> - Is the issue already patched (version up-to-date or patch applied manually) in Nixpkgs's `master` branch?
>   - **No**:
>     - [Submit a security fix][security-fixes];
>     - Once the fix is merged into `master`, [submit the change to the vulnerable release branch(es)](../CONTRIBUTING.md#how-to-backport-pull-requests);
>   - **Yes**: [Backport the change to the vulnerable release branch(es)](../CONTRIBUTING.md#how-to-backport-pull-requests).
> - When the patch has made it into all the relevant branches (`master`, and the vulnerable releases), close the relevant issue(s).

Breaking changes are also allowed for security reasons, but this seems good, even though the latest release is from 2024.
