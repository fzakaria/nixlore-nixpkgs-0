From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.kanagawa: init at 0-unstable-2026-01-02
Date: Mon, 18 May 2026 04:26:05 +0000
Message-ID: <521433.c4474337177@nixpkgs.nixlore.dev>
In-Reply-To: <521433@nixpkgs.nixlore.dev>
References: <521433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521433#issuecomment-4474337177
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yazi plugin and yazi flavor should be different things. I think we should add a `mkYaziFlavor` function, similar to `mkYaziPlugin`, and then this PR and https://github.com/NixOS/nixpkgs/pull/473362 should both use this function. I'd like to know how other maintainers view this.
