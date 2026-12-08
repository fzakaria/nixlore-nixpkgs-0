From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pirate-radio-launcher: init at 0.14.0
Date: Tue, 08 Dec 2026 17:06:16 +0000
Message-ID: <598414.c7524567471@nixpkgs.nixlore.dev>
In-Reply-To: <598414@nixpkgs.nixlore.dev>
References: <598414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598414#issuecomment-7524567471
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Otherwise, the only feedback would be maybe patching out the 'Check for updates' button.

I looked into this and there doesn't seem to be a clean way to patch that out. The launcher also checks for updates by itself at every startup
I'd ask upstream for an opt-out such as an environment variable for distro packages before doing a hack to disable it.
