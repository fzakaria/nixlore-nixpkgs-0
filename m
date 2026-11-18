From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] martin: fix build with newer gcc
Date: Wed, 18 Nov 2026 09:47:57 +0000
Message-ID: <581447.c6974907633@nixpkgs.nixlore.dev>
In-Reply-To: <581447@nixpkgs.nixlore.dev>
References: <581447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581447#issuecomment-6974907633
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`passthru.tests` requires significant work apparently, mainly to work around the sandbox limitation it seems. So I propose to merge this and I'll do a follow-up with fixes for the tests @NixOS/geospatial
