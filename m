From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.125.0 -> 0.128.0
Date: Fri, 01 May 2026 06:45:01 +0000
Message-ID: <515153.c4358199702@nixpkgs.nixlore.dev>
In-Reply-To: <515153@nixpkgs.nixlore.dev>
References: <515153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515153#issuecomment-4358199702
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 0.126.0, a bump like this does not seem to be sufficient on `aarch64-darwin`, the binary size is too large for the linker now.
