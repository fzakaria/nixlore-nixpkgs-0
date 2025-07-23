From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: Add warning when Rust JSON format is used
Date: Wed, 23 Jul 2025 02:17:51 +0000
Message-ID: <427521.c3105403630@nixpkgs.nixlore.dev>
In-Reply-To: <427521@nixpkgs.nixlore.dev>
References: <427521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427521#issuecomment-3105403630
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I’m missing something, but I don’t see this as necessary or desirable. The breaking changes in the linked PR seem minor and I don’t think users expect functionality like this to hew to stability guidelines as strict as for source code (which even then has quite some wiggle room; the `time` breakage was certainly higher‐impact than this). We’ve also talked about using JSON targets in Nixpkgs to solve problems we’ve had with Rust target specification, which would be incompatible with it triggering evaluation warnings.
