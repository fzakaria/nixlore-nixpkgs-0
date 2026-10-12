From: "dilan-pauli" <dilan-pauli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroclaw: enable channel-matrix feature by default
Date: Mon, 12 Oct 2026 05:58:56 +0000
Message-ID: <572726.c6118652311@nixpkgs.nixlore.dev>
In-Reply-To: <572726@nixpkgs.nixlore.dev>
References: <572726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572726#issuecomment-6118652311
X-GitHub-Login: dilan-pauli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @drupol! Done — moved the `lib.optionals` block to the end of `cargoBuildFlags`.
