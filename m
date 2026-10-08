From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6.qtmultimedia: fix PipeWire runtime loading
Date: Thu, 08 Oct 2026 17:18:22 +0000
Message-ID: <569859.c6065253039@nixpkgs.nixlore.dev>
In-Reply-To: <569859@nixpkgs.nixlore.dev>
References: <569859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569859#issuecomment-6065253039
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt 6.12 includes an option to stop dynamically loading Pipewire and just link it normally instead. I'll enable that and cherry-pick your other commits to #568749.
