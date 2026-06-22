From: "samhatter" <samhatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-desktop: enable egl
Date: Mon, 22 Jun 2026 20:48:28 +0000
Message-ID: <531202.c4772909624@nixpkgs.nixlore.dev>
In-Reply-To: <531202@nixpkgs.nixlore.dev>
References: <531202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531202#issuecomment-4772909624
X-GitHub-Login: samhatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so egl is absolutely necessary for intel machines, but causes issues with nvidia machines. In the future I think the cleanest fix might be wiring in extaEnv so that users can easily override if they have intel and need to enable egl
