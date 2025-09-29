From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bolt-launcher: fix notifications
Date: Mon, 29 Sep 2025 16:14:58 +0000
Message-ID: <447213.c3347890371@nixpkgs.nixlore.dev>
In-Reply-To: <447213@nixpkgs.nixlore.dev>
References: <447213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447213#issuecomment-3347890371
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nezia1 Do you also notice this issue? Please check the simple fix I submitted, let me know if you are aware of a better solution for this. Thank you!

LGTM, this is very reasonable. it is 100% my fault as when I first packaged bolt-launcher, we spent so much time fixing the then broken libcef (which pretty much was completely incorrectly packaged), that I did not even realize it needed extra dependencies in the first place. It has also never been an issue for me, as I mostly use more lightweight/tiling window managers setups, so perhaps it has something to do with this?

Actually, libnotify does not even seem to actually be listed on the repo as a dependency..? Perhaps this is something that Adamcake omitted. Regardless, good catch and thanks a lot for your last PRs 🙏🏻
