From: "timoteuszelle" <timoteuszelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] framework-led-matrix-monitor: init at 2.1.3
Date: Thu, 22 Oct 2026 16:10:39 +0000
Message-ID: <464268.c6345460350@nixpkgs.nixlore.dev>
In-Reply-To: <464268@nixpkgs.nixlore.dev>
References: <464268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464268#issuecomment-6345460350
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated this PR from 1.1.1 to v2.1.3 and rebased it onto current master.

The package now follows the current `led_mon` layout, including the equalizer and weather dependencies. This also adds the NixOS module as `services.led-matrix-monitoring`.

@fabaff could you take another look when you have a moment? The earlier suggestions are still in the expression (`tag` and `changelog`). Thanks!
