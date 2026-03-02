From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: 1.5.0 -> 1.6.0
Date: Mon, 02 Mar 2026 12:56:31 +0000
Message-ID: <490353.c3984237189@nixpkgs.nixlore.dev>
In-Reply-To: <490353@nixpkgs.nixlore.dev>
References: <490353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490353#issuecomment-3984237189
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pentago temporary fix: https://github.com/NixOS/nixpkgs/issues/493775#issuecomment-3969526444
Its a yt-dlp issue (pulled in due to mpv usage)
The base issue is already fixed https://github.com/NixOS/nixpkgs/pull/493943 but i guess feishin's mpv shouldnt be pulling in yt-dlp anyway so thats probably a bug of another sort
