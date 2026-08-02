From: "ashsystems" <ashsystems@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discourse v2026.1.4 -> 2026.7.0 [tracking issue]
Date: Sun, 02 Aug 2026 02:54:33 +0000
Message-ID: <548288.c5154797449@nixpkgs.nixlore.dev>
In-Reply-To: <548288@nixpkgs.nixlore.dev>
References: <548288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548288#issuecomment-5154797449
X-GitHub-Login: ashsystems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course, as soon as i make this, I find a solution. re https://github.com/rubyjs/mini_racer/issues/422#issuecomment-5154784227 , disabling the `mini_racer_single_threaded` option (enabled by default in the official config) fixes the segfault. The tests now pass.
