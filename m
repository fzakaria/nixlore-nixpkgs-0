From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Allow jukebox mode to work
Date: Wed, 28 Oct 2026 19:16:14 +0000
Message-ID: <579919.c6478290488@nixpkgs.nixlore.dev>
In-Reply-To: <579919@nixpkgs.nixlore.dev>
References: <579919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579919#issuecomment-6478290488
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> idk if you tried the navidrome-cli but create user is supposed to be there along with its --admin flag.

Yes, but it requires you to input the password via stdin, and the nixos test script is implemeted serially. So it blocks on password input, but you can't make the script enter anything to stdin until the cli command finishes.
