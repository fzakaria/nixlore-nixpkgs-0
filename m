From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: get rid of readline segfault
Date: Wed, 30 Jul 2025 16:46:16 +0000
Message-ID: <429221.c3137114078@nixpkgs.nixlore.dev>
In-Reply-To: <429221@nixpkgs.nixlore.dev>
References: <429221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429221#issuecomment-3137114078
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Github Actions are still pretty slow. ~~The only remaining checks are related to darwin. They are not applicable for our changes and iwd itself because it's Linux-only. I'm thus bypassing the rules and merge anyway.~~ Actually the error is still the API limit. The changes evaluate cleanly for me, so let's merge.
