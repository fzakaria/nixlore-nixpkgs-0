From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minidsp: set meta.mainProgram
Date: Sun, 01 Mar 2026 17:33:21 +0000
Message-ID: <495560.c3980575131@nixpkgs.nixlore.dev>
In-Reply-To: <495560@nixpkgs.nixlore.dev>
References: <495560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495560#issuecomment-3980575131
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized that the mainProgram can also be "minidspd" (the daemon), so I'm going to use `lib.getExe' pkgs.minidsp "minidsp"` in my config and close this PR.
