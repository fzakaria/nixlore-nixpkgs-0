From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ustreamer: 6.40 -> 6.55
Date: Sun, 19 Apr 2026 16:15:35 +0000
Message-ID: <507940.c4276308634@nixpkgs.nixlore.dev>
In-Reply-To: <507940@nixpkgs.nixlore.dev>
References: <507940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507940#issuecomment-4276308634
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No longer (directly) depends on glib? [pikvm/ustreamer@38c6917](https://github.com/pikvm/ustreamer/commit/38c6917644910b10f9b99d0c99c332b5405909aa)

Just tried building without glib. It does not work as the code still includes `<glib.h>`.
