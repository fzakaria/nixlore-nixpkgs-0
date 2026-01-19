From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dioxus-cli: fix missing wasm-bindgen-cli runtime dependency
Date: Mon, 19 Jan 2026 09:00:41 +0000
Message-ID: <478568.c3767196153@nixpkgs.nixlore.dev>
In-Reply-To: <478568@nixpkgs.nixlore.dev>
References: <478568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478568#issuecomment-3767196153
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this mean that nixpkgs’ `dioxus-cli` can no longer be used to build Dioxus projects with a `wasm-bindgen` version that is different from the one in nixpkgs? I used to provide in `PATH` a `wasm-bindgen-cli` matching the `wasm-bingen` used in my `Cargo.lock`, but IIUC the `wrapProgram --prefix PATH …` call means that `dx` ignores anything I might add to the `PATH`. Is there any reason why `--suffix` wouldn’t be better here?

That might have been an oversight on my part, sorry it broke your workflow. Feel free to open an issue and assign it to me, I can test if `--suffix` works and open a PR fixing it if that's the case
