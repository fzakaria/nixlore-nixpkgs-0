From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] xencelabs: init at 1.3.4-26
Date: Tue, 10 Mar 2026 22:57:04 +0000
Message-ID: <486455.c4034984136@nixpkgs.nixlore.dev>
In-Reply-To: <486455@nixpkgs.nixlore.dev>
References: <486455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486455#issuecomment-4034984136
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which is strange because the xorg build input seems to work fine when i build the package locally.

The xorg namespace has been phased out (see #479553). You are probably on an older base of the `master` branch so it might still be in your revision of `nixpkgs`.
