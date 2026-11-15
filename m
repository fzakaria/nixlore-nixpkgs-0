From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README: disallow AI maintainers
Date: Sun, 15 Nov 2026 16:24:11 +0000
Message-ID: <588650.rc4579196053@nixpkgs.nixlore.dev>
In-Reply-To: <588650.patch.774b39e462b8@nixpkgs.nixlore.dev>
References: <588650@nixpkgs.nixlore.dev> <588650.patch.774b39e462b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588650#discussion_r4579196053
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -24,6 +24,11 @@ In case of critical security updates, the [security team](https://nixos.org/comm
>  In case of conflict, the maintainer takes priority and is allowed to revert the changes.
>  This can happen for example if the maintainer was on holiday.
>  
> +> [!NOTE]
> +> In accordance with the [Automation/AI policy](../CONTRIBUTING.md#automationai-policy), each contribution needs to have a responsible person in the loop.
> +> This policy extends to maintainers especially, requiring all maintainers to be a person capable of taking on responsibility for the packages in nixpkgs they maintain.

The capitalization of `nixpkgs` vs `Nixpkgs` is inconsistent, but i honestly don't know which one we actually want and this PR isn't the place for this discussion anyways.
