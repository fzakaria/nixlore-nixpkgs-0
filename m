From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aider-chat: ImportError: cannot import name '_imaging' from 'PIL'
Date: Sat, 27 Sep 2025 22:31:57 +0000
Message-ID: <437839.c3342086432@nixpkgs.nixlore.dev>
In-Reply-To: <437839@nixpkgs.nixlore.dev>
References: <437839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437839#issuecomment-3342086432
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If its just tests and linters couldnt we have people override the deps of the aider they use to add the other dependencies they usually use to be part of the aider they build.

So say i want aider to run ruff, and ty on a project then i add those deps to my local aider so that its always able to use those tools.

Am i missing something that wouldnt be possible this way ?
