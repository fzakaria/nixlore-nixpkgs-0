From: "sigasigasiga" <sigasigasiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-copilot-cli: broken keychain support
Date: Fri, 08 May 2026 08:39:20 +0000
Message-ID: <516899.c4404989445@nixpkgs.nixlore.dev>
In-Reply-To: <516899@nixpkgs.nixlore.dev>
References: <516899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516899#issuecomment-4404989445
X-GitHub-Login: sigasigasiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried force-feeding glib alongside libsecret using `LD_LIBRARY_PATH="<path to glib>/lib:<path to libsecret>/lib" copilot` but it got no success.

FHS wrapper however did fix this problem.

@dbreyfogle what do you think about this whole thing? Is it possible to wrap it in an FHS environment for Linux to fix the issue? Or am I doing something wrong and it can be fixed without introducing the FHS env wrapper?
