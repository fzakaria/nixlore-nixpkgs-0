From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] gradle: set to gradle_9
Date: Mon, 31 Aug 2026 06:44:36 +0000
Message-ID: <558158.c5474755411@nixpkgs.nixlore.dev>
In-Reply-To: <558158@nixpkgs.nixlore.dev>
References: <558158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558158#issuecomment-5474755411
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `kaiju` failure gives us pause as it's referring to a library in Gradle. However OfBorg doesn't seem to be complaining, so I assume it's broken on master too?

The `mindustry` failures don't seem to be on Gradle, so I assume they're also broken on master.

I need to sleep, but if you can verify those aren't caused by this PR then this should be good to merge.
