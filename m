From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_cosh:_0.4.0_=E2=86=92_0.4.1;_vimPlugins.cosh:_i?= =?utf-8?q?nit_at_0.4.1?=
Date: Fri, 16 Oct 2026 02:32:22 +0000
Message-ID: <574272.c6206726764@nixpkgs.nixlore.dev>
In-Reply-To: <574272@nixpkgs.nixlore.dev>
References: <574272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574272#issuecomment-6206726764
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked an LLM & it returned that a lot of things using `.ch`. In this case these are in conflict with GNU Chill (in `gcc`). Weighing it, I think gating with a global to disable is the right call since folks compiling telecom-related code aren’t likely the same ones installing this plugin.
