From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astropy: 7.2.0 -> 8.0.0
Date: Tue, 30 Jun 2026 15:55:06 +0000
Message-ID: <536746.c4845456665@nixpkgs.nixlore.dev>
In-Reply-To: <536746@nixpkgs.nixlore.dev>
References: <536746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536746#issuecomment-4845456665
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What was the error for you? There should not be any errors if it was merged into staging-next

I tested on 2 platforms != x86_64-linux, and the errors were dependencies that failed to compile. I wouldn't worry about that this is a very common scenario to be at in Nixpkgs' staging-next workflow - aarch64-{linux,darwin} specific failures are fixed later in the workflow and often after `staging-next` is merged into `master`.
