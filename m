From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli: build bundle, 0.30.0 -> 0.31.0
Date: Mon, 02 Mar 2026 08:26:55 +0000
Message-ID: <493475.c3982885722@nixpkgs.nixlore.dev>
In-Reply-To: <493475@nixpkgs.nixlore.dev>
References: <493475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493475#issuecomment-3982885722
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream PR google-gemini/gemini-cli#20154 modified the shebang in `gemini.js` (v0.31.0), which `patchShebangs` cannot handle correctly.
I've introduced `makeWrapper` in #495738 to resolve this for `gemini-cli-bin`.
I'm concerned this might also impact the bundle build.
