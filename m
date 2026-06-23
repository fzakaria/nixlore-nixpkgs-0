From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] staging-nixos merge for 2026-06-19
Date: Tue, 23 Jun 2026 06:49:02 +0000
Message-ID: <533280.c4776506185@nixpkgs.nixlore.dev>
In-Reply-To: <533280@nixpkgs.nixlore.dev>
References: <533280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533280#issuecomment-4776506185
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 603fc91c3326 nixos/system-path: don't link `/etc/xdg/` uncoditionally

So that's the culprit.  I guess it's best to continue the discussion on PR #530382 then.
