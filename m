From: "dastarruer" <dastarruer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk_4_1: Tauri app renders incorrectly
Date: Sun, 27 Sep 2026 14:32:36 +0000
Message-ID: <539384.c5856747555@nixpkgs.nixlore.dev>
In-Reply-To: <539384@nixpkgs.nixlore.dev>
References: <539384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539384#issuecomment-5856747555
X-GitHub-Login: dastarruer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was actually a environment variable (don’t recall which one but if you look through the commit history you’ll find it), which might be why everything is fine on your end.

If those missing packages are required to build the app, it’d be best to open a PR to add them, since I’m not actively contributing to the project rn. Thanks for taking a look though!
