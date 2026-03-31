From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: 4.2.630 -> 4.2.653
Date: Tue, 31 Mar 2026 22:48:15 +0000
Message-ID: <501296.c4166130012@nixpkgs.nixlore.dev>
In-Reply-To: <501296@nixpkgs.nixlore.dev>
References: <501296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501296#issuecomment-4166130012
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm unable to build this:
> 
> ```
> error: Cannot build '/nix/store/lf074j6ni54jd626zfhb5bgxz16m9vyp-beeper-4.2.653-extracted.drv'.
>        Reason: builder failed with exit code 4.
>        Output paths:
>          /nix/store/fx9n39crwkc1dkg3p9wmlsq61lmih60z-beeper-4.2.653-extracted
>        Last 4 log lines:
>        > Uncompress 6v3c74shdzsrzcm628p9pw4z0hn8p8s9-Beeper-4.2.653-x86_64.AppImage of type 02 @ offset 188392
>        >
>        > 6v3c74shdzsrzcm628p9pw4z0hn8p8s9-Beeper-4.2.653-x86_64.AppImage is now installed in /nix/store/fx9n39crwkc1dkg3p9wmlsq61lmih60z-beeper-4.2.653-extracted
>        > sed: no input files
>        For full logs, run:
>          nix log /nix/store/lf074j6ni54jd626zfhb5bgxz16m9vyp-beeper-4.2.653-extracted.drv
> ```

My mistake, checked and there was a change in the underlying files that requires a change, which I've made in the review.
