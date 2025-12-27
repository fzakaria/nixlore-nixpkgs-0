From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python314Packages.numpy: fix build with python3.14.1
Date: Sat, 27 Dec 2025 02:38:16 +0000
Message-ID: <474476.c3693588646@nixpkgs.nixlore.dev>
In-Reply-To: <474476@nixpkgs.nixlore.dev>
References: <474476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474476#issuecomment-3693588646
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5/5 fail on aarch64-darwin. Let's guard this to aarch64-darwin only.
