From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: 0.4.5 -> 0.10.2
Date: Fri, 31 Jul 2026 10:52:06 +0000
Message-ID: <535812.c5142082447@nixpkgs.nixlore.dev>
In-Reply-To: <535812@nixpkgs.nixlore.dev>
References: <535812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535812#issuecomment-5142082447
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works great, although it doesn't pick up user's qt platformtheme/style and only uses default iconset.

it should use it if you have pkexec or using the built in wrapper as it passes the env vars through to the root instance.

not sure if anything changed, I made the previous version so not sure how much this has changed, especially as the source version number has changed quite a bit as well.
