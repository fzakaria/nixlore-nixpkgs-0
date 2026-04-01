From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owntracks-frontend: init at 2.15.3
Date: Wed, 01 Apr 2026 07:23:11 +0000
Message-ID: <503243.r4042222953@nixpkgs.nixlore.dev>
In-Reply-To: <503243@nixpkgs.nixlore.dev>
References: <503243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503243#pullrequestreview-4042222953
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please don't bundle the runtime config with the package build, this causes rebuilds on each config change. 

The package should most probably just read a file at runtime, the path can and should be configurable (suggest a patch upstream or patch it in nixpkgs if needed). 

Managing the config file itself should be left to a nixos module on nixos
