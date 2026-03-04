From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl-lsp: init at 0.5.3
Date: Wed, 04 Mar 2026 15:23:16 +0000
Message-ID: <474002.c3998243620@nixpkgs.nixlore.dev>
In-Reply-To: <474002@nixpkgs.nixlore.dev>
References: <474002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474002#issuecomment-3998243620
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Plugin [id: 'org.gradle.kotlin.kotlin-dsl', version: '6.4.2'] was not found in any of the following sources:

In the current [deps.json](https://github.com/ryota2357/nixpkgs/blob/234f3519cb01afba84470f7f00c3932073a2d4c8/pkgs/by-name/pk/pkl-lsp/deps.json#L219), version `6.4.1` of said plugin is mentioned. I hope updating the mitmcache helps here since it's a simple bump.

Might also have to do something with the fact that kotlin doesn't seem to support JDK25 yet. We might have to fall back to JDK21 if possible.
