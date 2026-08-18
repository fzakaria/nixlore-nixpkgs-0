From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librewolf-unwrapped: 153.0.4-1 -> 154.0-2
Date: Tue, 18 Aug 2026 13:32:05 +0000
Message-ID: <553838.c5328902042@nixpkgs.nixlore.dev>
In-Reply-To: <553838@nixpkgs.nixlore.dev>
References: <553838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553838#issuecomment-5328902042
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we switch to fetchFromForgejo in `src.nix` as Librewolf source code is now hosted on [librewolf.dev](https://librewolf.dev/librewolf/source)?
> 
> ie:
> 
> ```nix
>   source = fetchFromForgejo (
>     src.source
>     // {
>       domain = "librewolf.dev";
>       owner = "librewolf";
>       repo = "source";
>       fetchSubmodules = true;
>     }
>   );
> ```

I am aware, I thought it should be better to make a separate PR for this. We would also need to change the update script.

Do you think we should make both changes together?
