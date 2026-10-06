From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use systemdLibs for logging and monitoring agents
Date: Tue, 06 Oct 2026 21:53:49 +0000
Message-ID: <569813.c6026147759@nixpkgs.nixlore.dev>
In-Reply-To: <569813@nixpkgs.nixlore.dev>
References: <569813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569813#issuecomment-6026147759
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might want to have a temporary fix on master with a local override for applications that need to read system logs, since the change to `systemdLibs` has to go to staging.
