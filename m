From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: cleanup, fix on aarch64-linux and darwin
Date: Tue, 26 May 2026 19:16:52 +0000
Message-ID: <524173.c4547779608@nixpkgs.nixlore.dev>
In-Reply-To: <524173@nixpkgs.nixlore.dev>
References: <524173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524173#issuecomment-4547779608
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And just to be clear did you reproduce it with a full nix-build or with an
incremental build?

On Tue, May 26, 2026 at 9:00 PM Gaétan Lepage ***@***.***>
wrote:

> *GaetanLepage* left a comment (NixOS/nixpkgs#524173)
> <https://github.com/NixOS/nixpkgs/pull/524173#issuecomment-4547646866>
>
> And this is with a nix build on ampere right? Could you copy /proc/cpuinfo
> on the failing machine?
>
> The failure? Yes. I was able to reproduce it on the Ampere system:
>
> ***@***.*** ~> lscpu
> Architecture:                aarch64
>   CPU op-mode(s):            32-bit, 64-bit
>   Byte Order:                Little Endian
> CPU(s):                      80
>   On-line CPU(s) list:       0-79
> Vendor ID:                   ARM
>   Model name:                Neoverse-N1
>     Model:                   1
>     Thread(s) per core:      1
>     Core(s) per socket:      80
>     Socket(s):               1
>     Stepping:                r3p1
>     Frequency boost:         disabled
>     CPU(s) scaling MHz:      52%
>     CPU max MHz:             3000.0000
>     CPU min MHz:             1000.0000
>     BogoMIPS:                50.00
>     Flags:                   fp asimd evtstrm aes pmull sha1 sha2 crc32 atomics fphp asimdhp cpuid asimdrdm lrcpc dcpop asimddp
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/524173?email_source=notifications&email_token=AAGLJT56C74ZKAZ7OPU6FVL44XSUJA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTINJUG43DINRYGY3KM4TFMFZW63VQOJSXM2LFO5PXEZLROVSXG5DFMSSWK5TFNZ2KYZTPN52GK4S7MNWGSY3L#issuecomment-4547646866>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAGLJT4RDRUMWZO5QCKGBYD44XSUJAVCNFSM6AAAAACZMVTKCOVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHM2DKNBXGY2DMOBWGY>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>
> You are receiving this because your review was requested.Message ID:
> ***@***.***>
>
