From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode: 1.15.7 -> 1.15.10
Date: Sat, 23 May 2026 13:58:37 +0000
Message-ID: <523270.c4525569128@nixpkgs.nixlore.dev>
In-Reply-To: <523270@nixpkgs.nixlore.dev>
References: <523270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523270#issuecomment-4525569128
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol On `x86_64-darwin`, we don't fix it.

Reasons:
- Platform is deprecated.
- Can't build. Can't test.
- Uninterested.
- Whoever has an interest, can fix it.
- Discussion has happened in the past. We could disable the platform. I think, it was disabled I don't remember exactly (Weird). => actually added to `badPlatforms` instead

Do you want me to disable the platform?
