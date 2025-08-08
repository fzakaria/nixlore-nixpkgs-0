From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cudaPackages: remove 11.0-11.7
Date: Fri, 08 Aug 2025 18:23:23 +0000
Message-ID: <430797.c3168943687@nixpkgs.nixlore.dev>
In-Reply-To: <430797@nixpkgs.nixlore.dev>
References: <430797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430797#issuecomment-3168943687
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[GCC 11](https://gcc.gnu.org/gcc-11/) and [12](https://gcc.gnu.org/gcc-12/) have now belatedly been marked as EOL on the official site and are [running into maintenance issues](https://github.com/NixOS/nixpkgs/pull/432060). I may follow up with further removal PRs if I have the time. (Note that GCC releases are marked EOL with the release of their final update but GCC 11 did not receive an update with the latest batch, so GCC 11 appearing to not be EOL at the time of the release of 25.05 was only an artefact of them being slow to update the site. I suggest not relying on anything but the latest three versions being available, as that is their consistent support policy for years now.)
