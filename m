From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins.drag: 0-unstable-2026-09-08 -> 0-unstable-2026-11-17
Date: Sun, 22 Nov 2026 00:26:00 +0000
Message-ID: <590312.c7071545048@nixpkgs.nixlore.dev>
In-Reply-To: <590312@nixpkgs.nixlore.dev>
References: <590312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590312#issuecomment-7071545048
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching and testing this @2gibbert! Confirmed the regression on Yazi 26.9.1 (`94de0735` passes `File: 0x...` userdata strings to `ripdrag` for selected files).

Closing this PR in favor of keeping `0-unstable-2026-09-08` (`5f6b2842`) until upstream resolves https://github.com/Joao-Queiroga/drag.yazi/issues/8 — opened https://github.com/Joao-Queiroga/drag.yazi/pull/9 to support both `File` (`>= 26.8.15`) and `Url` (`< 26.8.15`) entries from `tab.selected`.
