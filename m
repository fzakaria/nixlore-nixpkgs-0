From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_globalprotect-openconnect_1.4.9_=E2=86=92_2?= =?utf-8?q?.5.1?=
Date: Wed, 01 Apr 2026 14:39:15 +0000
Message-ID: <505440.c4170570414@nixpkgs.nixlore.dev>
In-Reply-To: <505440@nixpkgs.nixlore.dev>
References: <505440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505440#issuecomment-4170570414
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the non-GUI v2 needs a module, as there is no persistent service to run.

However, I guess we could hack up a quick module to provide the tiny bit of wrapping I documented in https://github.com/NixOS/nixpkgs/pull/316526#issuecomment-2408694444, if others find it useful?
