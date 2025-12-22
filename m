From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/autobrr: use AUTOBRR__SESSION_SECRET_FILE
Date: Mon, 22 Dec 2025 15:31:39 +0000
Message-ID: <466312.c3682579716@nixpkgs.nixlore.dev>
In-Reply-To: <466312@nixpkgs.nixlore.dev>
References: <466312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466312#issuecomment-3682579716
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the mistake. Added an additional test to reduce the chance of it happening again. 

Also took the liberty to do some additional changes, feel free to leave feedback if you don't agree. The following changes were done:
- The test are no in the package passthru, so it's run on package updates
- You're added as the maintainer for this module :)
- The `settings` option now has modules, so that user setting get merged with the default, instead of overriding all defaults. The default settings are still the same, so no change in that regard.
