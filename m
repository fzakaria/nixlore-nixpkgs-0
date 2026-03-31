From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 31 Mar 2026 08:57:18 +0000
Message-ID: <446307.c4161016485@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4161016485
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm... we could provide two additional lists:
1. A list for additional groups which the (Dynamic-)User should be assigned to
2. A list for additional (read-only) paths for the service.

I can give it a try later. Sounds reasonable to have options for those two things and this shouldn't be too complex too implement.

**EDIT:**
I'm waiting for some feedback first, if the suggested fix of @rharish101 works first before applying the change.
