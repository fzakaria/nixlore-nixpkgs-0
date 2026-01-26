From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jfsutils: split man, dev & lib outputs
Date: Mon, 26 Jan 2026 09:50:34 +0000
Message-ID: <483024.c3798714646@nixpkgs.nixlore.dev>
In-Reply-To: <483024@nixpkgs.nixlore.dev>
References: <483024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483024#issuecomment-3798714646
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a small semantic correction to `nixos/modules/tasks/filesystems/jfs.nix` to use `lib.getBin`. Although a `bin` output wasn't added here this is not strictly needed. But in principal it's a good idea to use it there. Will merge when CI is green.
