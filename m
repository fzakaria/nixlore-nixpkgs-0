From: "xyproto" <xyproto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mtpaint
Date: Wed, 11 Mar 2026 21:05:42 +0000
Message-ID: <497068.c4042210617@nixpkgs.nixlore.dev>
In-Reply-To: <497068@nixpkgs.nixlore.dev>
References: <497068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497068#issuecomment-4042210617
X-GitHub-Login: xyproto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `-D_GNU_SOURCE`  to `CFLAGS` did the trick for the `mtpaint` Arch Linux package.
