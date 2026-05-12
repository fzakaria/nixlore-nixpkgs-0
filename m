From: "langfingaz" <langfingaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] valkey: skip flaky test
Date: Tue, 12 May 2026 11:21:57 +0000
Message-ID: <519263.c4429991449@nixpkgs.nixlore.dev>
In-Reply-To: <519263@nixpkgs.nixlore.dev>
References: <519263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519263#issuecomment-4429991449
X-GitHub-Login: langfingaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After building valkey from stable nixpkgs failed ~2h ago, I tried this commit and valkey was sucessfully built on my machine. Thanks for the fix!

I tested it by using the commit hash of this merge request with: `nix build github:NixOS/nixpkgs/527fdf2f25fcb1802722a734309418f55e032dc0#valkey --print-build-logs --verbose`
