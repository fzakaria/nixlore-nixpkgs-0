From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracearr: init at 2.5.1
Date: Wed, 15 Apr 2026 16:19:33 +0000
Message-ID: <486972.c4253686157@nixpkgs.nixlore.dev>
In-Reply-To: <486972@nixpkgs.nixlore.dev>
References: <486972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486972#issuecomment-4253686157
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ethnt I'm not sure we can take the upstream maintainer's word on this. Other nixpkgs packages or modules which depend on the MaxMind database, either patch it out, or expect you to provide a license key. As for highcharts, the crux of upstream's argument is that: other open source projects do it; and Highsoft doesn't enforce their license terms. Neither of those is a defensible position in my opinion.

The only approach forward I can see for this PR, is to mark the package as unfree (so Hydra doesn't build it, and it's not cached anywhere) and add a comment linking to my upstream issue noting there is dispute over the open source license.
