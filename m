From: "stvhay" <stvhay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mpv 0.41.0 produces binary that crashes with CODESIGNING Invalid Page on macOS 26.4 aarch64-darwin
Date: Mon, 20 Apr 2026 12:07:18 +0000
Message-ID: <510685.c4280533201@nixpkgs.nixlore.dev>
In-Reply-To: <510685@nixpkgs.nixlore.dev>
References: <510685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510685#issuecomment-4280533201
X-GitHub-Login: stvhay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not so sure that is a fix for the bug I was experiencing. In fact, the version check was what caught the underlying ffmpeg issue. I am running in a typical MacOS environment (e.g. not headless), so I can't speak to whether running ```mpv --version``` crashes in CI.

Perhaps this issue is resolved when #510121 is resolved?
