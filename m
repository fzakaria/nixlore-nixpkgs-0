From: "any1here" <any1here@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin-unwrapped: 150.0.1-1 -> 150.0.2-1
Date: Wed, 17 Jun 2026 16:08:21 +0000
Message-ID: <518061.c4732646784@nixpkgs.nixlore.dev>
In-Reply-To: <518061@nixpkgs.nixlore.dev>
References: <518061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518061#issuecomment-4732646784
X-GitHub-Login: any1here
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fxzzi Create the file at `librewolf/defaults/pref/local-settings.js` (where this is your install location) and add `pref("general.config.sandbox_enabled", false);` to it
