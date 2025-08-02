From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ubootAppleM1: init at 2025.07
Date: Sat, 02 Aug 2025 23:58:46 +0000
Message-ID: <430267.c3146861322@nixpkgs.nixlore.dev>
In-Reply-To: <430267@nixpkgs.nixlore.dev>
References: <430267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430267#issuecomment-3146861322
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should wait and see what the Asahi team come next release of Uboot (in October). Currently, it seems like M2 support isn't on the table which is a serious regression for existing users of asahi-uboot (plus other features like multi-OS support mentioned) and since nixpkgs shouldn't accept more vendor uboots there's not much we can do (unless we can prove that these regressions aren't accurate).

At the very least, we have a working derivation builder for upstream uboot for anyone who wants to use it for now.
