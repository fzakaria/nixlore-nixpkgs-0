From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htb-toolkit: init at 1.0.0
Date: Wed, 21 Oct 2026 11:12:33 +0000
Message-ID: <571504.c6314519229@nixpkgs.nixlore.dev>
In-Reply-To: <571504@nixpkgs.nixlore.dev>
References: <571504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571504#issuecomment-6314519229
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The patch has issues.
> 
> ```shell
> warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
> error: Cannot build '/nix/store/gx2hwpzbll48b9bnz2higghjrf0avbhs-htb-toolkit-1.0.0-unstable-2026-07-14.drv'.
>        Reason: builder failed with exit code 1.
>        Output paths:
>          /nix/store/ycf6fcxpgh747ms96flsjxhznb54ri70-htb-toolkit-1.0.0-unstable-2026-07-14
>        Last 18 log lines:
>        > Running phase: unpackPhase
>        > unpacking source archive /nix/store/c1kbmf80ivy21z574qi2rfl34ip02i5p-source
>        > source root is source
>        > Executing cargoSetupPostUnpackHook
>        > Finished cargoSetupPostUnpackHook
>        > Running phase: patchPhase
>        > applying patch /nix/store/3wfpj08qmhz6nj7kwismzhanv7klcjn1-disable-shell-prompt-change.patch
>        > patching file src/main.rs
>        > patching file src/manage.rs
>        > patching file src/play.rs
>        > patching file src/types.rs
>        > Hunk #2 succeeded at 497 (offset 23 lines).
>        > patching file src/utils.rs
>        > Hunk #1 succeeded at 6 with fuzz 2 (offset -1 lines).
>        > Hunk #2 FAILED at 24.
>        > Hunk #3 FAILED at 195.
>        > Hunk #4 succeeded at 241 (offset 37 lines).
>        > 2 out of 4 hunks FAILED -- saving rejects to file src/utils.rs.rej
>        For full logs, run:
>          nix-store -l /nix/store/gx2hwpzbll48b9bnz2higghjrf0avbhs-htb-toolkit-1.0.0-unstable-2026-07-14.drv
> ```

I removed the patch entirely. It was useless. Set prompt_change=no by default in htb-toolkit config file.
