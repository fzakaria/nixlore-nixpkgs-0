From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh-unwrapped: fix postInstall cleanup
Date: Wed, 18 Mar 2026 16:14:28 +0000
Message-ID: <500839.c4083785337@nixpkgs.nixlore.dev>
In-Reply-To: <500839@nixpkgs.nixlore.dev>
References: <500839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500839#issuecomment-4083785337
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've switched upstream package to `canExecute` because I was under the impression that it was more "correct" for a binary crate. While I still cannot see the value of `emulatorAvailable` here, I am not going to object because they appear correct nevertheless.

The `postFixup` cleanup looks good. If you'd like, you can use the same helper for the upstream package as as a PR, and I'll merge it as well.
