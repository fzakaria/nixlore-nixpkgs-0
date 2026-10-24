From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpac: use cacert bundle instead of vendored CA bundle
Date: Sat, 24 Oct 2026 17:12:10 +0000
Message-ID: <577803.c6387140001@nixpkgs.nixlore.dev>
In-Reply-To: <577803@nixpkgs.nixlore.dev>
References: <577803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577803#issuecomment-6387140001
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failures of dash-mpd-cli and tdarr were already there before this PR: shaka-packager fails with gcc 16 ([NixOS/nixpkgs#571536](https://github.com/NixOS/nixpkgs/issues/571536)), and handbrake builds ffmpeg-full with a patch that no longer applies ([NixOS/nixpkgs#576333](https://github.com/NixOS/nixpkgs/issues/576333), fix in [NixOS/nixpkgs#576407](https://github.com/NixOS/nixpkgs/pull/576407)). Neither failure is related to this PR.

Approved.
