From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: facetimehd-calibration
Date: Thu, 28 Aug 2025 21:26:34 +0000
Message-ID: <430685.c3234990123@nixpkgs.nixlore.dev>
In-Reply-To: <430685@nixpkgs.nixlore.dev>
References: <430685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430685#issuecomment-3234990123
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for late night answer. It's just that the rest of the script already implemented a retry/continue-at method by using https://github.com/lolbinarycat/nixpkgs/blob/4d7a4fbd9f634d0c2f1e660d3981e965b3513466/pkgs/build-support/fetchurl/builder.sh#L50

Maybe TCP errors were not creating the right exit code? I guess then the second if `--continue-at` part should have been removed at least?
