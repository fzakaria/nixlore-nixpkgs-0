From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_webkitgtk=5F6=5F0:_2.52.3_=E2=86=92_2.52.4?=
Date: Wed, 03 Jun 2026 22:06:53 +0000
Message-ID: <527169.c4617115030@nixpkgs.nixlore.dev>
In-Reply-To: <527169@nixpkgs.nixlore.dev>
References: <527169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527169#issuecomment-4617115030
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WebKitGTK 2.52.4 introduces a configure-phase regression on certain exotic platforms, see https://bugs.webkit.org/show_bug.cgi?id=316083. Applying https://github.com/WebKit/WebKit/commit/a6bc685a685c8f16c919dc6310a62a26971d396e should resolve the issue.
