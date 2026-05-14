From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: fix darwin build
Date: Thu, 14 May 2026 20:49:23 +0000
Message-ID: <519887.c4454614662@nixpkgs.nixlore.dev>
In-Reply-To: <519887@nixpkgs.nixlore.dev>
References: <519887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519887#issuecomment-4454614662
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the homebrew formula, and didn't spot anything there: https://github.com/Homebrew/homebrew-core/blob/ce6c9df7c516fd75215106df38991524b4aec702/Formula/n/notmuch.rb

Maybe this is an issue with our Darwin stdenv?
