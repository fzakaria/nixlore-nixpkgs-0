From: "sid115" <sid115@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: qwen-code
Date: Fri, 01 Aug 2025 13:36:56 +0000
Message-ID: <427851.c3144624082@nixpkgs.nixlore.dev>
In-Reply-To: <427851@nixpkgs.nixlore.dev>
References: <427851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427851#issuecomment-3144624082
X-GitHub-Login: sid115
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly, yes. Upstream's `package-lock.json` still produces `npm error code ENOTCACHED`, though. A PR with an updated `package-lock.json` would be appropriate here, I think. You should be able to patch the source in the Nix package to avoid the error but I do not know how to do this in `buildNpmPackage`.
