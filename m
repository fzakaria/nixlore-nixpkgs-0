From: "NullString1" <NullString1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add rtl8852cu driver
Date: Sun, 15 Feb 2026 12:25:08 +0000
Message-ID: <489524.c3904359940@nixpkgs.nixlore.dev>
In-Reply-To: <489524@nixpkgs.nixlore.dev>
References: <489524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489524#issuecomment-3904359940
X-GitHub-Login: NullString1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should be supported in the upstream kernel since 6.19. Is there a reason you can't use that?

Ah, had no idea it was added I missed that as I've been using this one for months. Updated my kernel and tested the upstream version and it works. Would it be worth keeping this one for older kernels?
