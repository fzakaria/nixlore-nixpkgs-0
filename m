From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: Warning about pip at startup
Date: Wed, 21 Jan 2026 11:14:23 +0000
Message-ID: <482215.c3777530959@nixpkgs.nixlore.dev>
In-Reply-To: <482215@nixpkgs.nixlore.dev>
References: <482215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482215#issuecomment-3777530959
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's normal.
You can use `home-assistant.override { skipPip = false; }` but I strongly recommend against that.
