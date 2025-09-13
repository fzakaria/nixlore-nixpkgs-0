From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve (failure to build tbb)
Date: Sat, 13 Sep 2025 01:29:16 +0000
Message-ID: <442409.c3287343302@nixpkgs.nixlore.dev>
In-Reply-To: <442409@nixpkgs.nixlore.dev>
References: <442409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442409#issuecomment-3287343302
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The full log you posted is not the logs from your original report, since the final log lines are not equivalent. I can also not reproduce the failure of that exact derivation on x86_64-linux.

However, this is not an error with davinci-resolve at all. At best it is an error with tbb. While it’s possible there is some non-determinism in tbb’s build, I think it’s more likely some transient issue related to resource constraints. Since no one can repro, I’m going to close. If you can repro, feel free to reopen.
