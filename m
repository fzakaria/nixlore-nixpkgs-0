From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add support for setting wireless regdom
Date: Wed, 28 Oct 2026 01:45:17 +0000
Message-ID: <528908.c6458430070@nixpkgs.nixlore.dev>
In-Reply-To: <528908@nixpkgs.nixlore.dev>
References: <528908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528908#issuecomment-6458430070
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also interested in this for the valve wireless dongle.

> with regdom at 00 the 6 GHz band is PASSIVE-SCAN, so the link is degraded.

Not sure what you mean by degraded, but for me it completely fails to connect, and `iw reg set CA` fixes it.

This PR seems to work fine for me.
