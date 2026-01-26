From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: crash when exporting: Error std::bad_alloc sending event 3 to object file
Date: Mon, 26 Jan 2026 17:51:27 +0000
Message-ID: <483990.c3800877653@nixpkgs.nixlore.dev>
In-Reply-To: <483990@nixpkgs.nixlore.dev>
References: <483990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483990#issuecomment-3800877653
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean? I just type `coredumpctl dump XX` and I can't interact with it.

Type `coredumpctl debug XX` it will drop you into a debugger, where you can type `bt`
