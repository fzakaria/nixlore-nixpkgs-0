From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hicolor-icon-theme: add patch to support 1024x1024 resolution
Date: Thu, 16 Apr 2026 07:22:50 +0000
Message-ID: <497432.c4258137294@nixpkgs.nixlore.dev>
In-Reply-To: <497432@nixpkgs.nixlore.dev>
References: <497432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497432#issuecomment-4258137294
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've merged #510472 to move the affected cases that _only_ include a 1024x1024 (or larger) icon to the spec-compliant fallback path instead. As the problem itself has been addressed for now, I think it makes sense to pursue adding 1024x1024 to upstream first, before patching it into nixpkgs.
