From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: fix build by reviving prebuilt Firefox 140 ESR
Date: Tue, 17 Nov 2026 02:21:29 +0000
Message-ID: <572466.c6935989247@nixpkgs.nixlore.dev>
In-Reply-To: <572466@nixpkgs.nixlore.dev>
References: <572466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572466#issuecomment-6935989247
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an issue tracking progress on this so users know when to disable the `permittedInsecurePackage` hack?

I don't think there is. I've had an assertion in my NixOS configuration that causes an eval failure whenever the Zotero version changes. From what I can tell, the hack can be removed once Zotero 11 is a thing.
