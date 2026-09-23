From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc13: 13.4.0 -> 13.5.0
Date: Wed, 23 Sep 2026 12:41:30 +0000
Message-ID: <562297.c5794999298@nixpkgs.nixlore.dev>
In-Reply-To: <562297@nixpkgs.nixlore.dev>
References: <562297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562297#issuecomment-5794999298
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, handled darwin myself. found out that the patch application of gcc-13-darwin-aarch64-support.patch conflicted in exactly one place. to avoid vendoring a 500 kB+ patch into every Nixpkgs download, i cheated and vendored only the file that conflicted, while pulling the rest. this should theoretically be fine now.

this fixes the build of gcc 13 in the current staging-next (#566094)
