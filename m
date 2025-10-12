From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons: fix update scripts
Date: Sun, 12 Oct 2025 16:37:27 +0000
Message-ID: <450498.c3394864137@nixpkgs.nixlore.dev>
In-Reply-To: <450498@nixpkgs.nixlore.dev>
References: <450498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450498#issuecomment-3394864137
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pass2fail also needs extraArgs = [ "--version=branch" ];, else it will attempt to update to the tag.

When I tested this, it didn't change the hash, so a r-ryantm PR shouldn't get made.
