From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: migrate python3Packages with toPythonApplication to by-name
Date: Wed, 03 Dec 2025 22:04:45 +0000
Message-ID: <454559.c3609036603@nixpkgs.nixlore.dev>
In-Reply-To: <454559@nixpkgs.nixlore.dev>
References: <454559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454559#issuecomment-3609036603
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see why `intersectAttrs` should be used. That would silence errors about unexpected arguments.

EDIT: Sorry, duplicate of https://github.com/NixOS/nixpkgs/pull/454559#discussion_r2480385902
