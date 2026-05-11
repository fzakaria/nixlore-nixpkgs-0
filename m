From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Mon, 11 May 2026 20:40:17 +0000
Message-ID: <507754.c4424995778@nixpkgs.nixlore.dev>
In-Reply-To: <507754@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#issuecomment-4424995778
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxcl If you're running linux, if you would right the drift that I seemed to have incurred in my fixes, to resolve the "substituteInPlace called without any files to operate on (files must come before options!)" issue, that would be excellent!

Just pr checkout this and run nix-build -A handy to get the logs, my guess is that it's an off-by-one path resolution error. @xilec If you would look at it too?
