From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpd-notification: 0.9.3 -> 0.9.4
Date: Tue, 08 Dec 2026 00:25:28 +0000
Message-ID: <598773.c7500657360@nixpkgs.nixlore.dev>
In-Reply-To: <598773@nixpkgs.nixlore.dev>
References: <598773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598773#issuecomment-7500657360
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, dropping custom installPhase was possible. had to manually set CC and DESTDIR. then mv'd build out of $out/usr into $out.

also, made systemdLibs part optional, and moved discount to nativeBuildInputs
