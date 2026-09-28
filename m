From: "Kruziikrel13" <Kruziikrel13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grayjay: unvendor CEF and fix aarch64-linux
Date: Mon, 28 Sep 2026 23:17:29 +0000
Message-ID: <566601.c5880466699@nixpkgs.nixlore.dev>
In-Reply-To: <566601@nixpkgs.nixlore.dev>
References: <566601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566601#issuecomment-5880466699
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think something in this might be causing videos to fail to load in the new grayjay build.

I ran a patched version of grayjay with this merged for a bit of today and my videos frequently stopped loading.

Reverting back to the nixpkgs-unstable version of grayjay resolved the loading stops almost immediately.
