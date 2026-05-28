From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: cleanup, fix on aarch64-linux and darwin
Date: Thu, 28 May 2026 17:19:57 +0000
Message-ID: <524173.c4566557146@nixpkgs.nixlore.dev>
In-Reply-To: <524173@nixpkgs.nixlore.dev>
References: <524173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524173#issuecomment-4566557146
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we take care of the cudatoolkit todo while we're at it?

On Thu, 28 May 2026, 18.36 Gaétan Lepage, ***@***.***> wrote:

> *GaetanLepage* left a comment (NixOS/nixpkgs#524173)
> <https://github.com/NixOS/nixpkgs/pull/524173#issuecomment-4566213126>
>
> The export DYLD_FALLBACK_LIBRARY_PATH=${lib.makeLibraryPath [ onnxruntime
> ]} shouldn't be needed any more.
>
> Indeed, good catch! I removed it.
>
> Should we vendor the patches or wait for the next colmap release?
>
> I'll vendor them for now, as it fixes the package build. As soon as the
> next release if available, we'll ditch them.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/524173?email_source=notifications&email_token=AAGLJT4ROZF4RIOZYJEDJZD45BTIJA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTINJWGYZDCMZRGI3KM4TFMFZW63VQOJSXM2LFO5PXEZLROVSXG5DFMSSWK5TFNZ2KYZTPN52GK4S7MNWGSY3L#issuecomment-4566213126>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAGLJT3YLLECSES2BD3P5NL45BTIJAVCNFSM6AAAAACZMVTKCOVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHM2DKNRWGIYTGMJSGY>
> .
> Triage notifications, keep track of coding agent tasks and review pull
> requests on the go with GitHub Mobile for iOS
> <https://github.com/notifications/mobile/ios/AAGLJTZPTHM2Y4RX34VGSY345BTIJA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTINJWGYZDCMZRGI3KM4TFMFZW63VQOJSXM2LFO5PXEZLROVSXG5DFMSSWK5TFNZ2KUZTPN52GK4S7NFXXG>
> and Android
> <https://github.com/notifications/mobile/android/AAGLJT4ZLX5EMGYGM4FB5Y345BTIJA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTINJWGYZDCMZRGI3KM4TFMFZW63VQOJSXM2LFO5PXEZLROVSXG5DFMSSWK5TFNZ2K4ZTPN52GK4S7MFXGI4TPNFSA>.
> Download it today!
> You are receiving this because your review was requested.Message ID:
> ***@***.***>
>
