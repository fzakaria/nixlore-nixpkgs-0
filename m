From: "jtrrll" <jtrrll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: use timedelta for timeouts and durations
Date: Mon, 03 Aug 2026 16:52:57 +0000
Message-ID: <542374.c5169283062@nixpkgs.nixlore.dev>
In-Reply-To: <542374@nixpkgs.nixlore.dev>
References: <542374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542374#issuecomment-5169283062
X-GitHub-Login: jtrrll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I updated the release notes and added a `_warn_if_numeric_duration` helper that does the same style of deprecation warning in places where the parameter type changed from `int`/`float` -> `Duration`, so that the following release can make a complete switch to `timedelta` and drop backward compatibility (if desired)
