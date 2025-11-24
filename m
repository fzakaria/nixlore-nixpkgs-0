From: "ethernet8023" <ethernet8023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.torch: cudnn runtime compilation fails - libnvrtc not in runpath
Date: Mon, 24 Nov 2025 17:52:55 +0000
Message-ID: <461334.c3572031826@nixpkgs.nixlore.dev>
In-Reply-To: <461334@nixpkgs.nixlore.dev>
References: <461334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461334#issuecomment-3572031826
X-GitHub-Login: ethernet8023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very related to, if not the exact same issue, as https://github.com/NixOS/nixpkgs/issues/296179
https://github.com/NixOS/nixpkgs/pull/315694 was designed to fix it, but somehow seems like it didn't.
