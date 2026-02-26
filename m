From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bintools-wrapper: Also define `RC<suffix>`
Date: Thu, 26 Feb 2026 02:09:19 +0000
Message-ID: <482391.c3963494867@nixpkgs.nixlore.dev>
In-Reply-To: <482391@nixpkgs.nixlore.dev>
References: <482391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482391#issuecomment-3963494867
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break things like freetype which use the `RC` variable when using LLVM. See #494211 for an example.
