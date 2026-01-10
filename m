From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] wasm-bindgen-cli_0_2_106: init at 0.2.106
Date: Sat, 10 Jan 2026 00:04:36 +0000
Message-ID: <475122.c3731077131@nixpkgs.nixlore.dev>
In-Reply-To: <475122@nixpkgs.nixlore.dev>
References: <475122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475122#issuecomment-3731077131
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this PR (+ https://github.com/NixOS/nixpkgs/pull/478568), dioxus-cli is broken on 25.11 (https://github.com/NixOS/nixpkgs/issues/478566). The backport (https://github.com/NixOS/nixpkgs/pull/475125) was merged without this dependency.
