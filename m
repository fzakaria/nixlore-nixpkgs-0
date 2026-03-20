From: "ricardomaps" <ricardomaps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hevel: init at 0-unstable-2026-05-07, neuswc: init at 0-unstable-2026-10-02, neuwld: init at 0-unstable-2026-08-13, nixos/hevel: init
Date: Fri, 20 Mar 2026 13:05:59 +0000
Message-ID: <501543.c4097859683@nixpkgs.nixlore.dev>
In-Reply-To: <501543@nixpkgs.nixlore.dev>
References: <501543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501543#issuecomment-4097859683
X-GitHub-Login: ricardomaps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ricardomaps I'm trying to get hevel working on NixOS. Perhaps you can help me to take a look at this? Currently, it's not launching properly:
> 
> ```
> $ hevel
> ERROR: Could not connect to swc-launch
> cannot initialize swc
> ```

I think you just need to do `swc-launch hevel`. The neulibs compositors are meant to be launched like this. Also it's common to need to set WLD_DRM_DUMB=1 in the shell because neuwld doesn't support a whole lot of hardware currently
