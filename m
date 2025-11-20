From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 7.79.0 -> 7.80.0
Date: Thu, 20 Nov 2025 09:46:41 +0000
Message-ID: <463404.c3556935713@nixpkgs.nixlore.dev>
In-Reply-To: <463404@nixpkgs.nixlore.dev>
References: <463404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463404#issuecomment-3556935713
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

electron core dump looks related to an upstream issue fixed in newer `electron_39` versions (39.2.1+).
EDIT: https://github.com/NixOS/nixpkgs/pull/463431 should fix the issue.
EDIT2: Tested that `signal-desktop` starts fine with this change cherry-picked on top of #463431.
