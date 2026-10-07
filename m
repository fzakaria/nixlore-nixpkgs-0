From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.licenses: move cuda licenses into it
Date: Wed, 07 Oct 2026 16:08:53 +0000
Message-ID: <571372.c6041856330@nixpkgs.nixlore.dev>
In-Reply-To: <571372@nixpkgs.nixlore.dev>
References: <571372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571372#issuecomment-6041856330
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think these are better code-generated (as they were before cuda13pr or thereabout) than declared statically, and I'm not sure they deserve so much space in lib.licenses, and personally I'd be happy with the allowLicenses-match-shortName approach we discussed at nixcon. Can't promise I'll jump to implement it any time soon though :see-no-evil:

On 7 October 2026 15:52:16 UTC, "nixpkgs-ci[bot]" ***@***.***> wrote:
>@nixpkgs-ci[bot] requested review from @NixOS/cuda-maintainers on: NixOS/nixpkgs#571372 lib.licenses: move cuda licenses into it.
>
