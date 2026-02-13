From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkwarden: 2.13.4 -> 2.13.5
Date: Fri, 13 Feb 2026 12:40:11 +0000
Message-ID: <483764.c3897008780@nixpkgs.nixlore.dev>
In-Reply-To: <483764@nixpkgs.nixlore.dev>
References: <483764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483764#issuecomment-3897008780
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hii, I checked the source fetch for v2.13.5. It resolves to different commit from v2.13.4, so the fetchFromGitHub hash also needs updating.

> Alternatively, another way you can do this is to force Nix to generate the hash by setting hash to lib.fakeHash. It will complain during the build and print the hash. Either way works.

You can also set it to an empty string, so `hash = "";` and the next build will fail with the hash. It's the same as using `lib.fakeHash` but shorter.
