From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan2: fix build with gcc15
Date: Thu, 25 Sep 2025 18:20:57 +0000
Message-ID: <446100.c3335377203@nixpkgs.nixlore.dev>
In-Reply-To: <446100@nixpkgs.nixlore.dev>
References: <446100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446100#issuecomment-3335377203
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this reported at the botan upstream?

Sorry, found original fix in `release-2` branch upstream (somehow could not find it before):
https://www.github.com/randombit/botan/pull/4584
https://github.com/randombit/botan/commit/f765f0b312f2998498f629d93369babfb2c975b4

Either way it should be a "temporary solution" until `botan2` is dropped as EOL in:
https://github.com/NixOS/nixpkgs/issues/445861
