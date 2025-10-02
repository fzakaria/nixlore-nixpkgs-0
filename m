From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level/release.nix: add jobs for packages rebuilt by enableRocm
Date: Thu, 02 Oct 2025 08:49:54 +0000
Message-ID: <446976.c3359939467@nixpkgs.nixlore.dev>
In-Reply-To: <446976@nixpkgs.nixlore.dev>
References: <446976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446976#issuecomment-3359939467
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see an indication of it being a temporary problem.  Even if the queue runner rewrite manages to handle this more efficiently, those 250k+ extra packages will need their database entries getting touched on every eval, etc.  So I think there will be significant extra costs in the foreseeable future.

Should I take this as objection to merging this PR as it is?  (I'd probably merge it to `staging-next` now otherwise.)
