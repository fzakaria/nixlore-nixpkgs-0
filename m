From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] daed: 1.0.0 -> 1.27.0, add nixos module and test
Date: Sun, 26 Apr 2026 17:07:59 +0000
Message-ID: <510895.rc3143835218@nixpkgs.nixlore.dev>
In-Reply-To: <510895.rc3143816159@nixpkgs.nixlore.dev>
References: <510895@nixpkgs.nixlore.dev> <510895.rc3143816159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510895#discussion_r3143835218
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/daed.nix b/nixos/modules/services/networking/daed.nix
> @@ -0,0 +1,139 @@
> +/*
> +  SPDX-License-Identifier: ISC AND MIT
> +
> +  This file is dual-licensed under the ISC License and the MIT License.

While permissive licenses rarely pose actual legal risks, the pedantic debates they spark can be exhausting. To reach a consensus, I will remove the ambiguous **"dual license"** phrasing but retain the **SPDX identifier** and the **"AND"** structure to ensure maximum clarity.
>
> **Side note:** Had **@oluceps** (the original author and `daed` maintainer) authored this PR, these legal technicalities likely wouldn't have surfaced. Since the tool is already in nixpkgs, reusing code from their ISC-licensed repository is the most logical path to provide better support.
