From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-faster-whisper: 2.5.0 -> 3.1.0
Date: Fri, 27 Feb 2026 15:07:58 +0000
Message-ID: <493887.rc2864790896@nixpkgs.nixlore.dev>
In-Reply-To: <493887.patch.dcbe848f6d98@nixpkgs.nixlore.dev>
References: <493887@nixpkgs.nixlore.dev> <493887.patch.dcbe848f6d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493887#discussion_r2864790896
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix

This can be removed because `toString` is a prelude builtin.
