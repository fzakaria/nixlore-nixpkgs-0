From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: Add macOS VMs
Date: Mon, 23 Feb 2026 08:58:52 +0000
Message-ID: <429189.rc2839710967@nixpkgs.nixlore.dev>
In-Reply-To: <429189.patch.4cd56ede33a6@nixpkgs.nixlore.dev>
References: <429189@nixpkgs.nixlore.dev> <429189.patch.4cd56ede33a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429189#discussion_r2839710967
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix

Let's not make the type attribute-dependent.
Bad: complicated UX, complicated code
Good: generalizing multiple kinds of machines under one attribute *could* be useful
Bad: we don't know exactly what that abstraction should be in practice

Best to postpone until we have a better picture, and separate options like in https://github.com/NixOS/nixpkgs/pull/478109 let us acquire that real world experience.
