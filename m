From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: fix MinGW atomic runtime bootstrap
Date: Fri, 14 Aug 2026 01:30:52 +0000
Message-ID: <539430.c5288368525@nixpkgs.nixlore.dev>
In-Reply-To: <539430@nixpkgs.nixlore.dev>
References: <539430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539430#issuecomment-5288368525
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@greg-hellings Excellent—thank you. The matching hashes and six successful native ARM64 runs cover the runtime gap I was concerned about, and the 16-thread rerun is particularly useful because it increases contention across the EXE/DLL boundary.

The `10.0.26200` result is expected for Windows 11: Windows retains the `10.0` NT version number, while build `26200` identifies Windows 11 25H2. The processor architecture value `12` also confirms ARM64.

I’ll add these results to the PR description and take the PR out of draft. Thanks again for testing this on actual hardware.
