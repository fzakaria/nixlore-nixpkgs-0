From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.modules: slight optimizations to override filtering
Date: Thu, 07 May 2026 19:53:48 +0000
Message-ID: <517603.c4400584943@nixpkgs.nixlore.dev>
In-Reply-To: <517603@nixpkgs.nixlore.dev>
References: <517603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517603#issuecomment-4400584943
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was `options.system.nixos.revision` changing, since I was changing my commit HEAD to compare changes. Setting that to null, I get the same hash for both the minimal config and my own.
