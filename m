From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zed-editor
Date: Fri, 09 Jan 2026 22:15:08 +0000
Message-ID: <478546.c3730752473@nixpkgs.nixlore.dev>
In-Reply-To: <478546@nixpkgs.nixlore.dev>
References: <478546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478546#issuecomment-3730752473
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the unwrap that causes the test failures, but I can't make much sense of it yet: https://github.com/zed-industries/zed/blob/e8b0ac131bc2bf80056f3769317ef57ebf32d0d1/crates/gpui/src/app/entity_map.rs#L301
