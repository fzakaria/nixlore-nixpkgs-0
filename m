From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] fetchNextcloudApp: add sha512
Date: Sun, 05 Oct 2025 14:52:40 +0000
Message-ID: <448860.c3369110581@nixpkgs.nixlore.dev>
In-Reply-To: <448860@nixpkgs.nixlore.dev>
References: <448860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448860#issuecomment-3369110581
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda that was the conflict why it was not possible to auto-cherrypick. If you check on release no tests are using it:
https://github.com/NixOS/nixpkgs/blob/release-25.05/pkgs/test/default.nix#L123
I just made it consistent with the rest to keep working the same.
