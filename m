From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored copies of libgit2 in Rust crates
Date: Mon, 09 Nov 2026 15:15:46 +0000
Message-ID: <570939.c6743619250@nixpkgs.nixlore.dev>
In-Reply-To: <570939@nixpkgs.nixlore.dev>
References: <570939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570939#issuecomment-6743619250
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `framework-settings.daemon` is also affected by this. I'm guessing `framework-tool`, `framework-tool-tui` and `framework-settings.daemon` are all affected due to them all depending on [`framework_lib`](https://github.com/FrameworkComputer/framework-system/tree/main/framework_lib).
