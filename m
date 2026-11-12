From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: add more mirrors
Date: Thu, 12 Nov 2026 12:51:07 +0000
Message-ID: <587166.c6824096936@nixpkgs.nixlore.dev>
In-Reply-To: <587166@nixpkgs.nixlore.dev>
References: <587166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587166#issuecomment-6824096936
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

right, but only when a hash is present. no hash or a `lib.fakeHash` will use tls. the concern is basically whether we will be principled *while running the update* to make sure it's right. i thiiiink we should be fine, i personally manually verify shasums/keys, but it is a concern.
