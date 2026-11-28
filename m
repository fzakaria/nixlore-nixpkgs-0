From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deno
Date: Sat, 28 Nov 2026 22:53:53 +0000
Message-ID: <594759.c7247058564@nixpkgs.nixlore.dev>
In-Reply-To: <594759@nixpkgs.nixlore.dev>
References: <594759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594759#issuecomment-7247058564
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

breaking PR is here https://github.com/NixOS/nixpkgs/pull/580339, @vcunat already reverted that in https://github.com/NixOS/nixpkgs/pull/594454, but it still needs to pass through Hydra for 26.05 (it already arrived on -small at the time of writing this; see https://nixpk.gs/pr-tracker.html?pr=594454 for progress)
