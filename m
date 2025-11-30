From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314: build with JIT support
Date: Sun, 30 Nov 2025 14:56:30 +0000
Message-ID: <446749.c3592636172@nixpkgs.nixlore.dev>
In-Reply-To: <446749@nixpkgs.nixlore.dev>
References: <446749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446749#issuecomment-3592636172
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To my knowledge, the logic looks fine. As long the JIT feature isn't enabled, it will keep building python as it used to. It would be nice to have a python314withJit packages maybe, so its more transparent that such a package exists and can be used (somehow flag it as experimental if possible).
