From: "fred-drake" <fred-drake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] traceway-cli: init at 1.8.14
Date: Thu, 09 Jul 2026 15:36:26 +0000
Message-ID: <528966.c4926874660@nixpkgs.nixlore.dev>
In-Reply-To: <528966@nixpkgs.nixlore.dev>
References: <528966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528966#issuecomment-4926874660
X-GitHub-Login: fred-drake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @SuperSandro2000 for taking the time to review this!

- Cleaned up comments
- Added `postInstall` gate with `lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)`
- Squashed commits for upstream repo cleanliness

Let me know if you have any questions!
