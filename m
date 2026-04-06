From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-generate-config: fix intel-npu imports
Date: Mon, 06 Apr 2026 23:30:49 +0000
Message-ID: <472318.c4195564749@nixpkgs.nixlore.dev>
In-Reply-To: <472318@nixpkgs.nixlore.dev>
References: <472318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472318#issuecomment-4195564749
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You shouldn't have merged this as is, because it imports a module at install time that should have been imported in module-list instead.
