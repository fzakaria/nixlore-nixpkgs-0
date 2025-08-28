From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: facetimehd-calibration
Date: Thu, 28 Aug 2025 21:16:16 +0000
Message-ID: <430685.c3234962973@nixpkgs.nixlore.dev>
In-Reply-To: <430685@nixpkgs.nixlore.dev>
References: <430685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430685#issuecomment-3234962973
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron Thanks for taking action. Unfortunately this not really address the bugs introduced with the previous PR https://github.com/NixOS/nixpkgs/pull/358042.

The other PR could be possible reverted either way, the code already had retries activated - or the Bash script should be cleaned up?
