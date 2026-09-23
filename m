From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] julia: fix building with glibc 2.44
Date: Wed, 23 Sep 2026 12:51:43 +0000
Message-ID: <565771.c5795174784@nixpkgs.nixlore.dev>
In-Reply-To: <565771@nixpkgs.nixlore.dev>
References: <565771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565771#issuecomment-5795174784
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you likely want to retarget this to staging-next now, as glibc has made its way there. you'll also have the dependencies cached (at least for x86_64-linux, and other platforms soon), so this should be much easier to test.
