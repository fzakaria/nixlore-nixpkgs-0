From: "sh4k095" <sh4k095@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: add matscipy (build failing)
Date: Fri, 15 Aug 2025 12:42:30 +0000
Message-ID: <433184.c3191416507@nixpkgs.nixlore.dev>
In-Reply-To: <433184@nixpkgs.nixlore.dev>
References: <433184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433184#issuecomment-3191416507
X-GitHub-Login: sh4k095
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient, I added the dependencies as requested. I am trying to build the package, but I face failure due to a script (`discorver_version.py`, in the original repository, [here](https://github.com/libAtoms/matscipy/blob/master/discover_version.py)) being unable to parse the package version. The script is trying to parse the package version either from git or from the first line of a file '`PKG-INFO`' and fails. Is there a way to get around this? Perhaps creating a `PKG-INFO` containing the version string upon building?
