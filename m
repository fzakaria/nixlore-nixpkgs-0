From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] daed: 1.0.0 -> 1.27.0, add nixos module and test
Date: Sun, 26 Apr 2026 16:52:40 +0000
Message-ID: <510895.rc3143816159@nixpkgs.nixlore.dev>
In-Reply-To: <510895.patch.f6fd2c8bfaf5@nixpkgs.nixlore.dev>
References: <510895@nixpkgs.nixlore.dev> <510895.patch.f6fd2c8bfaf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510895#discussion_r3143816159
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/daed.nix b/nixos/modules/services/networking/daed.nix
> @@ -0,0 +1,139 @@
> +/*
> +  SPDX-License-Identifier: ISC AND MIT
> +
> +  This file is dual-licensed under the ISC License and the MIT License.

“Dual-licensed” means “or”, not “and”, i.e. the copyright holder let’s _the user_ choose which license to take the code under. If I understand correctly, you used some ISC-licensed code, added your modifications, and licensed those modifications under MIT – so there is a mix of code licensed under different (luckily, compatible) licenses.

My point is: the SPDX header is correct, but the comment can be misleading.

I’m not really sure if there are any strict rules for Nixpkgs, e.g. I see some modules licensed under GPL. I think it would be easier to just keep ISC for the whole file (assuming you are willing to apply it to your changes, of course).
