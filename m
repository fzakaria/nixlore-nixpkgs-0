From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake: SIGILL on x86_64
Date: Sat, 16 May 2026 03:54:12 +0000
Message-ID: <520396.c4465458121@nixpkgs.nixlore.dev>
In-Reply-To: <520396@nixpkgs.nixlore.dev>
References: <520396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520396#issuecomment-4465458121
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can try later today, but I would be surprised if a SIGILL would be
related to a compiler being available or not...

On Sat, 16 May 2026, 1.04 Michael Daniels, ***@***.***> wrote:

> *mdaniels5757* left a comment (NixOS/nixpkgs#520396)
> <https://github.com/NixOS/nixpkgs/issues/520396#issuecomment-4464108985>
>
> Do you have a C/C++ compiler in your $PATH? I can reproduce the "unknown"
> identifications if I don't have one in my PATH, but when I add GCC it
> succeeds for me.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/520396#issuecomment-4464108985>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AASATXSWMJM4QFXA7MBE4MT426H7BAVCNFSM6AAAAACY7J3JLWVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHM2DINRUGEYDQOJYGU>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
