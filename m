From: "Red-M" <Red-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: Allow multiarch builds to work
Date: Sat, 02 May 2026 22:27:21 +0000
Message-ID: <473267.c4364855300@nixpkgs.nixlore.dev>
In-Reply-To: <473267@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267#issuecomment-4364855300
X-GitHub-Login: Red-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if we also add support for the use case you made this for to the NixOS module?

Honestly, with the amount of push back to just this PR, I don't really feel like anyone is going to accept the multi-arch builds for xrizer and monado or understand the builds, even before considering adding options to enable this in the monado and xrizer modules.


This was patch 1 for both monado and xrizer, there is a second build to merge the x64 and x32 builds together to provide the required libraries and manifests but if there is such an uphill struggle to get just this PR in, then the second build has no hope at all.
