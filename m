From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Fri, 18 Sep 2026 02:42:17 +0000
Message-ID: <547296.c5724367641@nixpkgs.nixlore.dev>
In-Reply-To: <547296@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#issuecomment-5724367641
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was one more python dep `xxhash` added. Looks like there are some warnings from a new wabbajack integration. Don't think there's any new hidden dependencies that are necessary.

There are some calls to ffmpeg, protontricks, and bubblewrap, but could be optional or not used, might take another look later.
