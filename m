From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] by-name-overlay: enable `structuredAttrs`, `strictDeps` and `parallelBuilding` for some directories
Date: Mon, 26 Jan 2026 18:05:26 +0000
Message-ID: <483445.c3800947542@nixpkgs.nixlore.dev>
In-Reply-To: <483445@nixpkgs.nixlore.dev>
References: <483445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483445#issuecomment-3800947542
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

your changes will greatlly reduce amount of rebuilds and will not really conflict with mine, i'll first pickup directories with least amount of rebuilds. ```__structuredAttrs = true``` also can be kept for the time being in derivations
