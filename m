From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu25: 25.0.0 -> 25.0.2
Date: Sat, 16 May 2026 22:04:24 +0000
Message-ID: <521095.c4468341723@nixpkgs.nixlore.dev>
In-Reply-To: <521095@nixpkgs.nixlore.dev>
References: <521095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521095#issuecomment-4468341723
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### aarch64-darwin

> ❌ 2 packages failed to build:

* `jextract` has a known issue that is fixed by PR #519643 
* `mediathekview` is also broken on Darwin for current `master`.  PR #501931 also fails on `darwin-aarch64`.
