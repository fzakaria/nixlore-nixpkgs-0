From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvapich: 2.3.7 -> 4.1
Date: Sat, 27 Dec 2025 00:44:53 +0000
Message-ID: <474418.c3693526225@nixpkgs.nixlore.dev>
In-Reply-To: <474418@nixpkgs.nixlore.dev>
References: <474418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474418#issuecomment-3693526225
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CC @sheepforce: scalapack works, but only with the "ucx", not the ofi.

I suppose that it better than nothing. Omnipath is basically dead and not supported on from generations newer than Skylake, and OpenMPI broke OmniPath partially too. I could not find any example of MVAPICH 4.1 actually being used on Omnipath. Interestingly MPICH works. That's somewhat puzzling but I think we don't need to be hold back ad infinitum by OmniPath? What do you think? (Although having an OpenMPI 4.x series available for OmniPath support on older machines would be great).
