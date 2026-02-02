From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkwarden: 2.13.4 -> 2.13.5
Date: Mon, 02 Feb 2026 12:58:15 +0000
Message-ID: <483764.c3834972518@nixpkgs.nixlore.dev>
In-Reply-To: <483764@nixpkgs.nixlore.dev>
References: <483764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483764#issuecomment-3834972518
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, another way you can do this is to force Nix to generate the hash by setting `hash` to `lib.fakeHash`. It will complain during the build and print the hash. Either way works.
