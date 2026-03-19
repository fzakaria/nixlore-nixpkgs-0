From: "mbwilding" <mbwilding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typescript-go: update buildGoModule from 125 to 126, 0-unstable-2026-02-11 -> 0-unstable-2026-03-19
Date: Thu, 19 Mar 2026 07:28:45 +0000
Message-ID: <501241.c4088333401@nixpkgs.nixlore.dev>
In-Reply-To: <501241@nixpkgs.nixlore.dev>
References: <501241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501241#issuecomment-4088333401
X-GitHub-Login: mbwilding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Info on the review error for the pi-coding-agent which is most certainly unrelated to my changes.
`This regular expression flag is only available when targeting 'es2024' or later.`

```
error: Cannot build '/nix/store/5d0fv3k4qrczb7vs2cwr993hjq02fws6-pi-coding-agent-0.58.3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/rkwh4gybdk3p1761kgkqgqbksiry9bhi-pi-coding-agent-0.58.3
       Last 25 log lines:
       > rebuilt dependencies successfully
       > patching script interpreter paths in node_modules
       > Finished npmConfigHook
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > packages/tui/src/utils.ts:32:100 - error TS1501: This regular expression flag is only available when targeting 'es2024' or later.
       >
       > 32 const zeroWidthRegex = /^(?:\p{Default_Ignorable_Code_Point}|\p{Control}|\p{Mark}|\p{Surrogate})+$/v;
       >                                                                                                       ~
       >
       > packages/tui/src/utils.ts:33:113 - error TS1501: This regular expression flag is only available when targeting 'es2024' or later.
       >
       > 33 const leadingNonPrintingRegex = /^[\p{Default_Ignorable_Code_Point}\p{Control}\p{Format}\p{Mark}\p{Surrogate}]+/v;
       >                                                                                                                    ~
       >
       > packages/tui/src/utils.ts:34:40 - error TS1501: This regular expression flag is only available when targeting 'es2024' or later.
       >
       > 34 const rgiEmojiRegex = /^\p{RGI_Emoji}$/v;
       >                                           ~
       >
       >
       > Found 3 errors in the same file, starting at: packages/tui/src/utils.ts:32
       >
       For full logs, run:
         nix log /nix/store/5d0fv3k4qrczb7vs2cwr993hjq02fws6-pi-coding-agent-0.58.3.drv
error: Cannot build '/nix/store/xycgwp3rkqyjwmr6pksbhd3qqvyl1a7s-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/r6aix06d4h5jsjcry8a2s7q6igj5fgsw-review-shel
```
