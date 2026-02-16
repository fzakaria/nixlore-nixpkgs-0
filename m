From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/traefik: refactor
Date: Mon, 16 Feb 2026 02:07:51 +0000
Message-ID: <482512.c3906086559@nixpkgs.nixlore.dev>
In-Reply-To: <482512@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512#issuecomment-3906086559
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this a little bit and I don't recognize this: https://github.com/NixOS/nixpkgs/pull/482512/changes#diff-023d14a18ce025c19e53d56dbf4a5f5ccb5d8e82676905b55cf31ffe385b5ac4R434-R444
I don't fully know what happened yet, but I do not think that code means what you think it means. I was quite intentional with how I implemented the changes, such that migration would be simple and that the new system would be powerful but not obtuse. I think I was too tolerant of changes, with the end result being a compromise between my initial idea and what others wanted.

Perhaps this is selfish, but I would propose we revert to my initial implementation of dynamic settings - I felt like it was a good way to add some quality of life without adding a black box that tries to do everything for you.
