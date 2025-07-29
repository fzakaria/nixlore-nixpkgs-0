From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.9.4
Date: Tue, 29 Jul 2025 21:53:04 +0000
Message-ID: <429463.c3134181297@nixpkgs.nixlore.dev>
In-Reply-To: <429463@nixpkgs.nixlore.dev>
References: <429463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429463#issuecomment-3134181297
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i think the only problem rn is that it crashes if i try to open a filius project.

fixed. it was missing the filechooser geschema that is now accesible thanks to the wrapGAppsHook3.
