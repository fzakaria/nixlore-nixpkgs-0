From: "ManUtopiK" <ManUtopiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bifrost: init at 2.3.2; nixos/bifrost: init
Date: Sat, 15 Aug 2026 17:33:20 +0000
Message-ID: <521236.c5303415283@nixpkgs.nixlore.dev>
In-Reply-To: <521236@nixpkgs.nixlore.dev>
References: <521236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521236#issuecomment-5303415283
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force-pushed: the init commit is now at 1.6.11 (was 1.6.7). Only the version, the three hashes and the `changelog` URL changed — upstream tags releases as `transports/vX.Y.Z`, so the previous `releases/tag/v${version}` link was dead. All three review suggestions from the previous round are unchanged. Built and tested on x86_64-linux: the embedded admin UI and the CLI flags used by the module (`-app-dir`, `-host`, `-port`, `-log-level`, `-log-style`) are all still there.
