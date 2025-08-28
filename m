From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] signal-desktop: fix darwin build
Date: Thu, 28 Aug 2025 21:28:35 +0000
Message-ID: <438033.c3234994528@nixpkgs.nixlore.dev>
In-Reply-To: <438033@nixpkgs.nixlore.dev>
References: <438033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438033#issuecomment-3234994528
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afh Would you be willing to help me get this building? I'm currently hanging at the  `signal-desktop.webrtc` build, which seems like it is missing all of the llvm compiler infrastructure. Not quite sure if the right way forward is a patch that hardcodes the version to the nix version provided as input, or if that file needs to be created.
