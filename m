From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udev: handle hardwareScan=false correctly
Date: Tue, 13 Oct 2026 12:37:37 +0000
Message-ID: <571682.r5503599970@nixpkgs.nixlore.dev>
In-Reply-To: <571682@nixpkgs.nixlore.dev>
References: <571682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571682#pullrequestreview-5503599970
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

vm test with `hardwareScan=false` stalls, but i couldn't even build the VM before this change so even if i can't really test it and stat `/etc/udev/rules.d/80-drivers.rules` in a VM this is an improvement and theoretically should be correct too.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
