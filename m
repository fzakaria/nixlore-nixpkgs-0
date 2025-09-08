From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] EDHM-UI: init at 3.0.46
Date: Mon, 08 Sep 2025 20:35:59 +0000
Message-ID: <440557.c3267919421@nixpkgs.nixlore.dev>
In-Reply-To: <440557@nixpkgs.nixlore.dev>
References: <440557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440557#issuecomment-3267919421
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please follow PR formatting guidelines.

The licensing of this is complex and I'm unsure how to reconcile it.
1. Within their release archives they distribute Microsoft proprietary DLLs, probably patched for hooking I would guess, but still.
2. https://github.com/psychicEgg/EDHM is non-redist and unfree, and this project is explicitly breaking that license. It is redistributing EDHM. There are no exceptions laid out in the non-redist licensing. 
3. The source of EDHM_UI itself is GPL3+
4. It distributes a bunch of third-party binaries.
