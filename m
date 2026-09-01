From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fmd-server: init module
Date: Tue, 01 Sep 2026 17:45:43 +0000
Message-ID: <553969.r5081227134@nixpkgs.nixlore.dev>
In-Reply-To: <553969@nixpkgs.nixlore.dev>
References: <553969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553969#pullrequestreview-5081227134
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is looking pretty good already!

Would you mind adding a test as well? Just checking that the service turns on and is listening on the given port.

Also, I noticed that the example config has `WebDir` pointing to `/usr/share/fmd-server/web/` by default. Do we need to handle that in this module?
