From: "kylemanna" <kylemanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparsePackages: init at 7.12.1
Date: Sat, 21 Nov 2026 21:47:55 +0000
Message-ID: <486083.c7069727193@nixpkgs.nixlore.dev>
In-Reply-To: <486083@nixpkgs.nixlore.dev>
References: <486083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486083#issuecomment-7069727193
X-GitHub-Login: kylemanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this! I hit this with `ouster-cli`. Building SuiteSparse with just the components Ceres needs dropped `gfortran-wrapper` from the CLI’s runtime closure and saved **743 MiB (47%)** on x86_64 Linux and **432 MiB (38%)** on cross-built aarch64 Linux.

Would you be open to wiring Ceres up to the split CHOLMOD and SPQR packages in this PR, as mentioned in the TODO?

What can I do to help move this along? I’d be happy to test the Ceres change and report back with closure measurements on both targets.
