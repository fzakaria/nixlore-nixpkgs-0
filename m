From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Mon, 24 Nov 2025 21:53:59 +0000
Message-ID: <459416.rc2557828745@nixpkgs.nixlore.dev>
In-Reply-To: <459416.r3502364920@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.r3502364920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2557828745
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/setRunpathEntries/setRunpathEntries.bash b/pkgs/build-support/setup-hooks/arrayUtilities/setRunpathEntries/setRunpathEntries.bash

I believe it doesn't make sense to replace a 2LOC patchelf invocation with a separate package. As above, I suggest this be dropped
