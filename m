From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codex: 0.92.0 -> 0.111.0
Date: Fri, 06 Mar 2026 20:31:25 +0000
Message-ID: <486323.c4013980625@nixpkgs.nixlore.dev>
In-Reply-To: <486323@nixpkgs.nixlore.dev>
References: <486323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486323#issuecomment-4013980625
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the file system ordering on different systems/disks is still an issue.

Maybe the patch could be extended to remove every problematic Cargo.toml file.
(To find them, you could glob for every Cargo.toml manually and check if the command fails.)
