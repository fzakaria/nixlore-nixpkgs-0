From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] palantir-java-format: init at 2.91.0
Date: Thu, 03 Sep 2026 14:12:26 +0000
Message-ID: <496426.c5527082003@nixpkgs.nixlore.dev>
In-Reply-To: <496426@nixpkgs.nixlore.dev>
References: <496426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496426#issuecomment-5527082003
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, just wanted to mention that I recently opened #549599 as an alternative to this, because I wanted to build palantir-java-format the recommended way as a native image instead of relying on Coursier to fetch all the prebuilt Jar files.

To make the build work without too much effort I did get rid of everything that isn't the CLI, so I'm not packaging any IDE or build system plugins. Let me know if you think that's acceptable (I don't see a big use case for these since they're usually downloaded through other channels anyway), and if you'd be fine with closing this in favor of my PR.
