From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodecode: init at 0.1.22
Date: Sun, 06 Dec 2026 12:49:52 +0000
Message-ID: <594340.c7457674599@nixpkgs.nixlore.dev>
In-Reply-To: <594340@nixpkgs.nixlore.dev>
References: <594340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594340#issuecomment-7457674599
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This runs fine on x86_64-linux.

On Darwin, the issue seems to be with sandboxing, due to `warm-image` trying to bind to 127.0.0.1:0 (`Condition USOCKET:OPERATION-NOT-PERMITTED-ERROR was signalled.`)

Also worth noting that the version is outdated (upstream is at 0.1.22).
