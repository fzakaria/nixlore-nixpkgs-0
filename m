From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlivePackages: add mainProgram to all packages with a single binary
Date: Sun, 17 May 2026 18:20:05 +0000
Message-ID: <521238.c4472064001@nixpkgs.nixlore.dev>
In-Reply-To: <521238@nixpkgs.nixlore.dev>
References: <521238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521238#issuecomment-4472064001
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Actually, rebuilds happen. I didn't know that changing meta would do that

mainProgram is special meta property that added as env var $NIX_MAIN_PROGRAM so rebuild is inevitable
