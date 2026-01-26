From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yajl: add bin & dev outputs
Date: Mon, 26 Jan 2026 19:28:40 +0000
Message-ID: <482332.c3801342812@nixpkgs.nixlore.dev>
In-Reply-To: <482332@nixpkgs.nixlore.dev>
References: <482332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482332#issuecomment-3801342812
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed you have been adding several multi-outputs. I am curious, is it helpful in the context of cross? or are you trying to minimize some closures ?

Correct - I'm trying to minimize closures of as much as possible packages, which should be helpful also for users who want to cross compile minimal bootable images. This sprint is based upon https://github.com/NixOS/nixpkgs/pull/171666 by @Izorkin.
