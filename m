From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraspberrypi: 0-unstable-2022-06-16 -> 0-unstable-2024-12-23
Date: Wed, 08 Oct 2025 12:16:33 +0000
Message-ID: <449772.c3381243018@nixpkgs.nixlore.dev>
In-Reply-To: <449772@nixpkgs.nixlore.dev>
References: <449772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449772#issuecomment-3381243018
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In retrospect, that is indeed a better solution.
This also softens any potential feature parity mismatch.

I'll rework this pull to just add the cmake flag and add a new package in time for 25.11, then maybe the removal/throw should be after.

And while the subpackages could be cool, I personally don't see much use
