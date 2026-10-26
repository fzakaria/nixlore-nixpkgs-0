From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-vault: 1.3.6 -> 1.3.9
Date: Mon, 26 Oct 2026 21:38:36 +0000
Message-ID: <579113.c6427961830@nixpkgs.nixlore.dev>
In-Reply-To: <579113@nixpkgs.nixlore.dev>
References: <579113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579113#issuecomment-6427961830
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, it doesn't.  Upstream's `Cargo.lock` has no `openssl-sys` or `native-tls`, since `reqwest` uses rustls, and that was already true at 1.3.6.
