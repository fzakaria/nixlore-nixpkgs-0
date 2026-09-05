From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lanraragi: 0.9.60 -> 0.9.81
Date: Sat, 05 Sep 2026 16:44:41 +0000
Message-ID: <503164.c5553278815@nixpkgs.nixlore.dev>
In-Reply-To: <503164@nixpkgs.nixlore.dev>
References: <503164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503164#issuecomment-5553278815
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has a lot of assumptions on what the CWD is and it also assumes writable project dir and such. Some of these changes are not really upstream-able.
I think I'll keep it like this for now.
