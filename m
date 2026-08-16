From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: update ffmpeg from 4 to 7
Date: Sun, 16 Aug 2026 09:00:51 +0000
Message-ID: <552655.c5306648511@nixpkgs.nixlore.dev>
In-Reply-To: <552655@nixpkgs.nixlore.dev>
References: <552655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552655#issuecomment-5306648511
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notice that this can also be verified without having to login by using strings:
```bash
strings -a ./result/share/spotify/.spotify-wrapped | grep -E '\.so([.][0-9]+)*$' | sort -u
```
