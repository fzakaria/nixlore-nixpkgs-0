From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcl.tclRequiresCheckHook: make compatible with structuredAttrs
Date: Mon, 20 Apr 2026 06:13:23 +0000
Message-ID: <508285.c4278285246@nixpkgs.nixlore.dev>
In-Reply-To: <508285@nixpkgs.nixlore.dev>
References: <508285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508285#issuecomment-4278285246
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just moved the `echo` inside the tcl code so it shows the same list used in the check (which should be the same, but in case it isn't it will be easier to debug)
