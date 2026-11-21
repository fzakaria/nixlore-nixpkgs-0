From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: Add apple-sdk_26 to buildInputs on Darwin
Date: Sat, 21 Nov 2026 08:48:32 +0000
Message-ID: <591131.r6004240388@nixpkgs.nixlore.dev>
In-Reply-To: <591131@nixpkgs.nixlore.dev>
References: <591131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591131#pullrequestreview-6004240388
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream doesn't state they _require_ SDK 26, and we already default to a minimum of macOS 14, so I don't think this is _needed_. It's however a good idea to track the target SDK of upstream so I'm not opposed to this change either, I'll do some testing later today with this change.

Edit: The motivation for upstream bumping the target SDK was to fix low battery performance issues on Apple Silicon devices, and we have dropped support for x86_64-darwin anyway so this is our only target now, so I'm leaning in favor.
