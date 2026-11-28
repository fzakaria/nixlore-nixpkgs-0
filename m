From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: add meta.mainDarwinApp
Date: Sat, 28 Nov 2026 23:33:11 +0000
Message-ID: <594474.c7247506938@nixpkgs.nixlore.dev>
In-Reply-To: <594474@nixpkgs.nixlore.dev>
References: <594474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594474#issuecomment-7247506938
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sorry, [@mdaniels5757](https://github.com/mdaniels5757) can you give me a moment to [read up on](https://github.com/NixOS/nixpkgs/pull/539500#issuecomment-7243422207) `meta.mainDarwinApp`? at a glance i'm thinking it would be better to make `meta.mainProgram` branch based on platform, or to extend the `copyDesktopItems` hook to be platform agnostic as well (i guess it is, via `desktopToDarwinBundle`?). i'm new enough to mac that idk if those idioms are appropriate or not yet though.

@uninsane I think that a standard way to find an app’s desktop launcher across Linux and macOS is worth exploring. I actually think it probably should be improved as well and it would be cool if it was.

Currently this PR leaves `bin/mpv` and the way it launches alone.

I suggest continuing the API design in the [original discussion](https://github.com/NixOS/nixpkgs/pull/539500#issuecomment-7243422207), where it can be considered across several packages.

However, with the current design of things now this change is appropriate and ready to be merged. It can be revisited in the future if the overall design changes for nixpkgs.
