From: "CameronCandau" <CameronCandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Wed, 10 Jun 2026 07:40:09 +0000
Message-ID: <530138.c4667780143@nixpkgs.nixlore.dev>
In-Reply-To: <530138@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#issuecomment-4667780143
X-GitHub-Login: CameronCandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yunusey Hey, thanks so much for your feedback! This was helpful.

I incorporated the `libsecret`/runtime library changes and pushed an update. The resulting binary now uses my secret store as expected.

I found that the unsafe secrets override was still necessary in `installCheck`, since the build sandbox doesn't have a secret store available.

I also noticed your implementation takes a few different packaging approaches. Since I'm new to nixpkgs, I'm not sure whether it's better to mirror those changes here as well, or keep this update minimal if the current version looks acceptable. 

Thanks!
