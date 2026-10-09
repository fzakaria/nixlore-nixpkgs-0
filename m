From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Fri, 09 Oct 2026 13:34:34 +0000
Message-ID: <537215.c6081986686@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-6081986686
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for applying the suggestions. The commit structure looks good now, and the `fwPrefix` approach for aarch64 is cleaner than what I had in mind.

FYI, 2.31226.0 was published to the apt repo today (amd64 and arm64), so `update.sh` should pick it up. I haven't tested that version yet.

Edit: Cowork works too on x86_64 with 659df59. The VM bundle downloaded, virtiofsd and qemu-system-x86_64 started, and the guest booted and ran `coworkd` fine.

Comment drafted with help from Claude Code (Opus 5.5).
