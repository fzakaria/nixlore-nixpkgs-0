From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: Sagemath is failed to build
Date: Sun, 26 Oct 2025 15:10:18 +0000
Message-ID: <455853.c3448617779@nixpkgs.nixlore.dev>
In-Reply-To: <455853@nixpkgs.nixlore.dev>
References: <455853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455853#issuecomment-3448617779
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure of `gmpy2`, which was causing downstream failures in Sage and your system configuration, has been resolved in this pull request: #455396. Sage now builds successfully on the current master branch. You can monitor when this fix is included in your desired NixOS channel here: https://nixpk.gs/pr-tracker.html?pr=455396.
