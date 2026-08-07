From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mediaharbor: init at 2.1.0
Date: Fri, 07 Aug 2026 16:01:00 +0000
Message-ID: <550041.c5219273703@nixpkgs.nixlore.dev>
In-Reply-To: <550041@nixpkgs.nixlore.dev>
References: <550041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550041#issuecomment-5219273703
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building it myself, yes `cargo-tauri` is used upstream and it must be used in this derivation. Otherwise some dependencies are not properly propagated (gstreamer primarily)
