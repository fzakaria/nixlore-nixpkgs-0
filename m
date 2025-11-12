From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Wed, 12 Nov 2025 13:43:17 +0000
Message-ID: <460892.c3522015152@nixpkgs.nixlore.dev>
In-Reply-To: <460892@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#issuecomment-3522015152
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went ahead and changed the license. Maybe you want to squash the last two commits.

I'm also not able to build yt-dlp-ejs (while building yt-dlp), apparently due to a missing package-lock.json. I repeated it on a second system with the same problem, just like ofborg here.
`ERROR: The package-lock.json file does not exist!`
