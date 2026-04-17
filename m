From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_vimPlugins.blink-pairs_0.4.1_=E2=86=92_0.5.?= =?utf-8?q?0?=
Date: Fri, 17 Apr 2026 07:22:28 +0000
Message-ID: <510620.c4266157083@nixpkgs.nixlore.dev>
In-Reply-To: <510620@nixpkgs.nixlore.dev>
References: <510620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510620#issuecomment-4266157083
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update fails because they now build against nightly and introduced [changes](https://github.com/saghen/blink.pairs/commit/2a7cb15f2c4bbbbe178ebf9f3fdae19aa6d28d39) that rely on breaking changes in nightly changes that are not available in the version of rust currently used in nixpkgs. I don't think there is a way to update until these changes get relased in rust and nixpkgs' rust gets updated.
