From: "Ar4m1s" <Ar4m1s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printers: add passwordFile and usernameFile option
Date: Sun, 11 Oct 2026 01:43:00 +0000
Message-ID: <567896.c6104299022@nixpkgs.nixlore.dev>
In-Reply-To: <567896@nixpkgs.nixlore.dev>
References: <567896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567896#issuecomment-6104299022
X-GitHub-Login: Ar4m1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently has an issue where the string is not interpolated because of how escapeShellArg is implemented, meaning it just does not work.
