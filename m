From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cataclysm-dda-git: Either remove or update
Date: Mon, 26 Oct 2026 18:23:30 +0000
Message-ID: <579261.c6424028853@nixpkgs.nixlore.dev>
In-Reply-To: <579261@nixpkgs.nixlore.dev>
References: <579261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579261#issuecomment-6424028853
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-git` *is* meant for overriding, and it is documented, although [in the Nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#cataclysm-dark-days-ahead), so it's less obvious and harder to find. 

The general idea has been to keep it updated enough that it can build whatever the tip of `master` on upstream is, but this has been a hit or miss (more often miss). To be reliable, this approach requires someone to keep up with building upstream `master` on a regular basis to catch whenever it breaks our derivation, and then updating `-git` to fix it, and nobody is really doing that, other than on an ad hoc basis.

I'd be in favor of removing it. This seems like the kind of thing that should be done outside of Nixpkgs. There was an argument for it at the time when upstream was taking 4 years to tag a new release, and so everyone was running `master`, but that no longer applies.
