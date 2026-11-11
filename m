From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: 0.7.2 -> 0.8.0
Date: Wed, 11 Nov 2026 14:03:21 +0000
Message-ID: <584599.c6797909244@nixpkgs.nixlore.dev>
In-Reply-To: <584599@nixpkgs.nixlore.dev>
References: <584599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584599#issuecomment-6797909244
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Sure, I'll look into it this afternoon.

Have you come across any other breakage? Can also create a revert PR for now if the fallout is too big. But iirc libcamera only has a small number of (important) consumers including pipewire, so if pipewire works with a simple patch the fallout will be okay-ish.
