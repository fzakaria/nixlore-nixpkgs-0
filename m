From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icesl: 2.4.1 -> 20261109
Date: Wed, 20 May 2026 18:08:39 +0000
Message-ID: <522309.c4501227776@nixpkgs.nixlore.dev>
In-Reply-To: <522309@nixpkgs.nixlore.dev>
References: <522309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522309#issuecomment-4501227776
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason mblock-mlink was failing is because they changed the download process. 
That URL now gets an HTML page not the deb package.
The deb package is now behind a cloudflare check, so let's remove the package altogether.
