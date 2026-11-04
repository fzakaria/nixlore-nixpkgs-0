From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdf5_2: 2.2.0 -> 2.2.0-unstable-2026-11-04
Date: Wed, 04 Nov 2026 17:04:26 +0000
Message-ID: <583109.c6636852455@nixpkgs.nixlore.dev>
In-Reply-To: <583109@nixpkgs.nixlore.dev>
References: <583109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583109#issuecomment-6636852455
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, new try. Applying the patches was impractical. They did not apply out of the box and left the build in a broken state. Updating to unstable seems the more practical solution.
I also fixed some things that were still broken after the initial PR.

I am also working on using `hdf5_2` as the default. So far it looks good. All major consumers appear to work with only minor interventions. I leave that for the next PR.
