From: "Compile-Time" <Compile-Time@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] tuxbox: init at 3.0.1
Date: Sun, 08 Mar 2026 17:22:43 +0000
Message-ID: <497955.c4019596413@nixpkgs.nixlore.dev>
In-Reply-To: <497955@nixpkgs.nixlore.dev>
References: <497955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497955#issuecomment-4019596413
X-GitHub-Login: Compile-Time
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing: Package can not be automatically backported due to changes in `buildPythonApplication`. master/unstable takes a function while stable (25.11) only accepts a attribute set.
