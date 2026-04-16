From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] optiland: init at 0.6.0
Date: Thu, 16 Apr 2026 09:28:27 +0000
Message-ID: <509199.c4258900254@nixpkgs.nixlore.dev>
In-Reply-To: <509199@nixpkgs.nixlore.dev>
References: <509199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509199#issuecomment-4258900254
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The final result contains a lot of stuff (lib, include, links to shiboken6 and PySide6) that I would expect to be covered by the wrapper or the underlying python derivation, but I guess that's expected / a misconception on my end?

I've been able to run it through, so it seems to work :)
