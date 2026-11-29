From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.json-tricks: fix pandas 3 compatibility
Date: Sun, 29 Nov 2026 21:00:25 +0000
Message-ID: <591468.c7262527482@nixpkgs.nixlore.dev>
In-Reply-To: <591468@nixpkgs.nixlore.dev>
References: <591468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591468#issuecomment-7262527482
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, without the patch the wrong dtype comes back after loading (`str` → `object`). I've switched the PR over: instead of skipping the test, it now includes the upstream patch from mverleg/pyjson_tricks#113. Thanks for pointing it out!

---

This comment was written by me in German and machine-translated.
