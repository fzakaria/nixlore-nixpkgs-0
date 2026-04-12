From: "SebastianWendel" <SebastianWendel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cangaroo: init at 0.10.0
Date: Sun, 12 Apr 2026 11:57:22 +0000
Message-ID: <504791.c4231452753@nixpkgs.nixlore.dev>
In-Reply-To: <504791@nixpkgs.nixlore.dev>
References: <504791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504791#issuecomment-4231452753
X-GitHub-Login: SebastianWendel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please see the failing CI action and fix its concerns.

Hey @SuperSandro2000 sure, I saw that too, and I left a comment on that regarding the "Note on strictDeps and __structuredAttrs."

I wasn't quite sure which direction to take—my current approach seems more like a workaround to me. I had discussed this with @K900  in the review channel, and he told me that this is likely a general issue with qmake.

If the current solution works for you, then it should be fine. Otherwise, I'd appreciate it if you could suggest another approach.
