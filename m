From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pnpm_11: init at 11.1.0
Date: Thu, 28 May 2026 13:28:04 +0000
Message-ID: <505103.c4564416931@nixpkgs.nixlore.dev>
In-Reply-To: <505103@nixpkgs.nixlore.dev>
References: <505103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505103#issuecomment-4564416931
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @hsjobeki are you using the `pnpm` package (which got changed from `pnpm_10` to `pnpm_11` in this PR), or `pnpm_10`? We recommend using a pinned version to avoid issues, this should be better communicated after #522535.
> 
> We rebuilt all packages ([#505103 (comment)](https://github.com/NixOS/nixpkgs/pull/505103#issuecomment-4427734661)) to make sure the build script changes didn't change existing FOD hashes, and we found no issues in nixpkgs packages. If your project is public I can take a look why our changes broke it. Otherwise can you provide more info on how you're using pnpm?

Ah it seems this was indeed the problem. I thought pnpm was pinned to pnpm_10. 
We copied the usage example from the docs; which at this point didn't mention to use a pinned pnpm version
