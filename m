From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zfs: boot fails if encrypted subdataset's encryption key isn't available
Date: Wed, 22 Jul 2026 19:31:52 +0000
Message-ID: <434524.c5050568471@nixpkgs.nixlore.dev>
In-Reply-To: <434524@nixpkgs.nixlore.dev>
References: <434524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434524#issuecomment-5050568471
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't do anything about missing keys, but you might be interested in `canmount=noauto` support in this PR: #544658
