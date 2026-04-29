From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: fix cross compilation
Date: Wed, 29 Apr 2026 15:55:44 +0000
Message-ID: <514760.r4198605044@nixpkgs.nixlore.dev>
In-Reply-To: <514760@nixpkgs.nixlore.dev>
References: <514760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514760#pullrequestreview-4198605044
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I used `lib.getExe` instead of putting it in `nativeBuildInputs` as it couldn't find the binary for some reason. Good that it works now.

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
