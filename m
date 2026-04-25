From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zellij: unable to install because of rustc dependency
Date: Sat, 25 Apr 2026 06:41:41 +0000
Message-ID: <512867.c4318380518@nixpkgs.nixlore.dev>
In-Reply-To: <512867@nixpkgs.nixlore.dev>
References: <512867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512867#issuecomment-4318380518
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please verify that it indeed does not build on unstable? Because I just tested this and it does build from unstable just fine (and from master as well)!

--

Edit: Ah yes, but it does not build on `nixos-25.11`.
CC @Hythera
