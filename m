From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openutau: 0.1.529 -> 0.1.565
Date: Tue, 25 Nov 2025 21:25:32 +0000
Message-ID: <465000.c3577649150@nixpkgs.nixlore.dev>
In-Reply-To: <465000@nixpkgs.nixlore.dev>
References: <465000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465000#issuecomment-3577649150
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Included `alsa-lib` as a dependency, as otherwise it could fail to properly detect any audio playback.
