From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postfix: run `postmap` with `-o` in the setup
Date: Sun, 22 Nov 2026 12:09:02 +0000
Message-ID: <591665.r6012123479@nixpkgs.nixlore.dev>
In-Reply-To: <591665@nixpkgs.nixlore.dev>
References: <591665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591665#pullrequestreview-6012123479
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Disabling the process'  privilege drop unconditionally seems extremely undesirable.
