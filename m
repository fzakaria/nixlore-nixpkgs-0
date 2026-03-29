From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix nmbd crash by disabling strictflexarrays1 hardening
Date: Sun, 29 Mar 2026 19:39:32 +0000
Message-ID: <504784.c4150946099@nixpkgs.nixlore.dev>
In-Reply-To: <504784@nixpkgs.nixlore.dev>
References: <504784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504784#issuecomment-4150946099
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not necessarily - most likely it just means that this project still uses >1-lengthed trailing array members as its flexible arrays.
