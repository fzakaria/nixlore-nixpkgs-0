From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qt5.qtbase: prepare for structuredAttrs
Date: Thu, 25 Dec 2025 01:12:13 +0000
Message-ID: <472655.c3690682124@nixpkgs.nixlore.dev>
In-Reply-To: <472655@nixpkgs.nixlore.dev>
References: <472655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472655#issuecomment-3690682124
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.optional` considered harmful... wasted a lot of time trying to get substitutions fixed, but the last error was actually `lib.optional` instead of `lib.optionals` invalidating `configureFlags` :(
