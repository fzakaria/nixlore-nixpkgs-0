From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prowlarr: 2.1.5.5216 -> 2.3.0.5236
Date: Sat, 29 Nov 2025 22:23:38 +0000
Message-ID: <463572.c3591987889@nixpkgs.nixlore.dev>
In-Reply-To: <463572@nixpkgs.nixlore.dev>
References: <463572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463572#issuecomment-3591987889
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if Darwin tests are failing but nobody's able/interested in fixing them i'd just set `doCheck = !stdenv.hostPlatform.isDarwin` & call that good.
