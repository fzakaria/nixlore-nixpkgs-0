From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: build with nvshmem support
Date: Fri, 10 Apr 2026 15:17:58 +0000
Message-ID: <508278.c4224783417@nixpkgs.nixlore.dev>
In-Reply-To: <508278@nixpkgs.nixlore.dev>
References: <508278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508278#issuecomment-4224783417
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I only had a brief glance for now, but I'd probably make it `? cudaSupport`, and keep the local flag so that it's easier for the user to disable out of tree?
> […](#)
> On 9 April 2026 21:37:58 UTC, Luna Nova ***@***.***> wrote: LunNova left a comment ([NixOS/nixpkgs#508278](https://github.com/NixOS/nixpkgs/pull/508278)) Unless there are known incompatibilities / issues seems more sensible to have this follow the cudaSupport toggle and avoid introducing a new flag that can rot. Not too familiar with the cuda platform stuff - is it unavailable for the jetson/arm sbc stuff?

Sure, done.
