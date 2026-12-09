From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkGoDerivation: install LICENSE and PATENTS file
Date: Wed, 09 Dec 2026 00:34:14 +0000
Message-ID: <599238.r6252076813@nixpkgs.nixlore.dev>
In-Reply-To: <599238@nixpkgs.nixlore.dev>
References: <599238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599238#pullrequestreview-6252076813
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209003414.m_C7tIlhbhALeJjXGmnyF7SA8m419kpoA4cSAPCnaW8@z>

Approved.

Makes sense to me. While you're at it, maybe add `PATENTS` too?

In the future I'm hoping to rip out this mechanism and replace it with distpack, but unfortunately that has issues with cross-compiling at the moment.

Reviewed-by: GraysonTinker <GraysonTinker@users.noreply.github.com>
