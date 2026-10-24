From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux-7.3-modules
Date: Sat, 24 Oct 2026 15:15:52 +0000
Message-ID: <578000.c6385890550@nixpkgs.nixlore.dev>
In-Reply-To: <578000@nixpkgs.nixlore.dev>
References: <578000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578000#issuecomment-6385890550
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * however I'm **not** using `v4l2loopback` directly

then I guess you are using it indirectly, because your log says `/nix/store/apvrr7vdmp7ac07a9rm3spjq9mp2ln3i-v4l2loopback-0.15.4`.

Can you check if https://github.com/NixOS/nixpkgs/pull/575861 fix your issue ?
