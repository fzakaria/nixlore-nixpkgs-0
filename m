From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel2200BGFirmware: split doc output
Date: Sat, 24 Jan 2026 18:12:47 +0000
Message-ID: <482655.c3795293725@nixpkgs.nixlore.dev>
In-Reply-To: <482655@nixpkgs.nixlore.dev>
References: <482655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482655#issuecomment-3795293725
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the motivation for this? `LICENSE` is only 12K…

Well you are right :) This PR is part of a sprint of PRs trying to decouple #171666 to individual changes. See:

- https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+author%3Adoronbehar+split+output

Basically when trying to minimize an image for a cross target, every byte counts!
