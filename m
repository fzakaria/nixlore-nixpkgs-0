From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/testing: support container-only nspawn nixos tests on darwin
Date: Tue, 20 Oct 2026 01:38:49 +0000
Message-ID: <563416.c6281301856@nixpkgs.nixlore.dev>
In-Reply-To: <563416@nixpkgs.nixlore.dev>
References: <563416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563416#issuecomment-6281301856
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shower thought: being able to pack multiple nspawn containers in a qemu could get handy to simulate larger clusters (each node a nspawn container) where software-under-test requires a particular kernel feature that a regular nspawn test could not access. I'm curious how far this approach could stretch in density comparing to regular multinode qemu tests...
