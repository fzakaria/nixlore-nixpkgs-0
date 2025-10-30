From: "dennisoderwald" <dennisoderwald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: VM agent isn't currently running (>= 6.17) [incus-agent is not longer available]
Date: Thu, 30 Oct 2025 15:39:42 +0000
Message-ID: <457018.c3468657445@nixpkgs.nixlore.dev>
In-Reply-To: <457018@nixpkgs.nixlore.dev>
References: <457018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457018#issuecomment-3468657445
X-GitHub-Login: dennisoderwald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you on 25.05 or 25.11? Your system metadata says 25.05, but stable doesn't have incus 6.17. Did you override virtualisation.incus.package on 25.05 to use incus from unstable? If so, that's an unsupported configuration as [#445389](https://github.com/NixOS/nixpkgs/pull/445389) also includes module changes.

Thanks for your really quick response @adamcstephens! I'm on 25.05 (github:nixos/nixpkgs/nixos-25.05), but yes, I'm using Incus from unstable (github:nixos/nixpkgs/nixpkgs-unstable) because I needed the latest version for certain bug fixes. Is this a general problem or just a temporary conflict with https://github.com/NixOS/nixpkgs/pull/445389? I was not aware that it is generally not possible to combine packages from two sources.

However, no error occurs during the build. Shouldn't it then terminate with an error?
