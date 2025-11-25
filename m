From: "icewind1991" <icewind1991@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/firefox-syncserver: Crashes with Access denied for user 'firefox-syncserver'@'localhost'
Date: Tue, 25 Nov 2025 19:46:10 +0000
Message-ID: <455602.c3577313513@nixpkgs.nixlore.dev>
In-Reply-To: <455602@nixpkgs.nixlore.dev>
References: <455602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455602#issuecomment-3577313513
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix it by adding a "real" `firefox-syncserver` account instead of relying on the `DynamicUser`.
