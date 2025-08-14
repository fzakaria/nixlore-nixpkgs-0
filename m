From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: random moments where screen gets locked
Date: Thu, 14 Aug 2025 17:01:43 +0000
Message-ID: <430719.c3189199432@nixpkgs.nixlore.dev>
In-Reply-To: <430719@nixpkgs.nixlore.dev>
References: <430719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430719#issuecomment-3189199432
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Aug 14 18:59:29 laptop .cosmic-comp-wrapped[1923]: Failed to submit rendering: Failed to submit result for display

                                                   Caused by:
                                                       0: The underlying drm surface encountered an error: DRM access error: Page flip commit failed on devi>
                                                       1: DRM access error: Page flip commit failed on device `Some("/dev/dri/card1")` (Permission denied (o>
                                                       2: Permission denied (os error 13)
Aug 14 19:00:27 laptop .cosmic-comp-wrapped[1923]: Failed to destroy old mode property blob: No such file or directory (os error 2)
lines 139-182/182 (END)
```
those are the only logs which I get at the time of the logout but I think those errors are appearing because I switched to another tty.
