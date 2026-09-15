From: "MaxwellDupre" <MaxwellDupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.wrapQtAppsHook: add GTK3 GSettings schemas
Date: Tue, 15 Sep 2026 17:05:28 +0000
Message-ID: <563250.c5684565717@nixpkgs.nixlore.dev>
In-Reply-To: <563250@nixpkgs.nixlore.dev>
References: <563250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563250#issuecomment-5684565717
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I took a look at #507455. I based the current GTK-side changes on that approach and tested the resulting GTK3 build with Kdenlive 26.08.1; Kdenlive builds and runs successfully without the GTK3 GSettings schema crash.
I see that #507455 was later closed because of the unresolved questions around the default-first helper behavior. I'll take those concerns into account rather than treating the three commits as a finished solution.
