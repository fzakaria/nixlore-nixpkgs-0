From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: 0.1.1-unstable-2019-11-20 -> 0.2.1, move to a maintained fork
Date: Sat, 16 May 2026 14:41:05 +0000
Message-ID: <520945.c4467157139@nixpkgs.nixlore.dev>
In-Reply-To: <520945@nixpkgs.nixlore.dev>
References: <520945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520945#issuecomment-4467157139
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potential changes for the future:
- drop the broken, incompatible `PlistBuddy` (and the custom linenoise dependency)
- drop the very incomplete `actool` now that we have a much better replacement

(Not necessary on their own - just in case we have another reason for a future update)
