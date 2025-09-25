From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/profiles/bashless: init
Date: Thu, 25 Sep 2025 10:46:36 +0000
Message-ID: <435428.c3333367476@nixpkgs.nixlore.dev>
In-Reply-To: <435428@nixpkgs.nixlore.dev>
References: <435428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435428#issuecomment-3333367476
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would there be an option to remove bash from the initrd without removing it from the full system? I think it would be reasonable to want a slimmer / more locked down early boot stage without necessarily removing behavior from the final booted system.

I think that would be a good idea. Maybe something like `boot.initrd.systemd.enableShell`.
