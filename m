From: "Moulberry" <Moulberry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pandoralauncher: init at 2.7.3
Date: Sun, 18 Jan 2026 12:28:09 +0000
Message-ID: <479811.c3765239623@nixpkgs.nixlore.dev>
In-Reply-To: <479811@nixpkgs.nixlore.dev>
References: <479811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479811#issuecomment-3765239623
X-GitHub-Login: Moulberry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the package is being built with a builtin binary (wrapper/LaunchWrapper.jar).
I haven't added this to a build script because I don't know how to automatically find a Java 8 JDK in a crossplatform way.
You might want to add a step to the nix build script to invoke wrapper/build.sh with a Java 8 JDK.
