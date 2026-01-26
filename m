From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: crash when exporting: Error std::bad_alloc sending event 3 to object file
Date: Mon, 26 Jan 2026 14:42:23 +0000
Message-ID: <483990.c3799951348@nixpkgs.nixlore.dev>
In-Reply-To: <483990@nixpkgs.nixlore.dev>
References: <483990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483990#issuecomment-3799951348
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Basically anything that should show me a file dialog crashes

Yeah maybe there is something wrong about qt file dialog in your desktop environment. Specifically, it might be qt5 specific. It would be nice if you can also try some other qt5 program's file dialog but I can't think of any on top of my mind

Also as Dmitry mentioned in the upstream ticket, if you can get a stacktrace it would be helpful (maybe through `coredumpctl`).

Another thing you might be able to try is my pending qt6 krita PR #471326
