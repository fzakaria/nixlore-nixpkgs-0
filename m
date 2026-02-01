From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri: gstreamer plugin for asset protocol
Date: Sun, 01 Feb 2026 12:40:20 +0000
Message-ID: <483356.c3830992862@nixpkgs.nixlore.dev>
In-Reply-To: <483356@nixpkgs.nixlore.dev>
References: <483356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483356#issuecomment-3830992862
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did that but the same error still occurs.

Ah yes. The broken function definition is still in the setup-hook with that, even if it isn't called. The syntax error is indeed on the closing of the empty function body. I opened  #485921 to hopefully fix it.
