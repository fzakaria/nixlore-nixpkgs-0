From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs/odoo: Spawning multiple workers does not work
Date: Thu, 22 Jan 2026 15:51:23 +0000
Message-ID: <437260.c3785156016@nixpkgs.nixlore.dev>
In-Reply-To: <437260@nixpkgs.nixlore.dev>
References: <437260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437260#issuecomment-3785156016
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you just `dontWrapPythonPrograms = true` and manually do any fix-up needed?
