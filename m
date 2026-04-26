From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: 11.4.1 -> 12.0.2, nixos/limine: update
Date: Sun, 26 Apr 2026 08:15:41 +0000
Message-ID: <513561.c4321603866@nixpkgs.nixlore.dev>
In-Reply-To: <513561@nixpkgs.nixlore.dev>
References: <513561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513561#issuecomment-4321603866
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The purpose of `limine enroll-config` is to store a checksum in the limine binary, not passing a checksum causes the command to fail.

We can merge this as is.
