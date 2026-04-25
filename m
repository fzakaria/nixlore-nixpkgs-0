From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 1.6.3 -> 1.6.4
Date: Sat, 25 Apr 2026 17:13:33 +0000
Message-ID: <512321.c4320144255@nixpkgs.nixlore.dev>
In-Reply-To: <512321@nixpkgs.nixlore.dev>
References: <512321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512321#issuecomment-4320144255
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pipewire 1.6.3 fails to load for ALL users which have rnnoise (or maybe even any ladspa plugin, not sure) enabled.

https://github.com/search?q=language%3Anix+%22noise_suppressor%22&type=code&p=1

every single one of these public configs will fail to load pipewire.
