From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_.NET_Core_tooling_stops_working_due_to_`=C3=B1`_in_release_?= =?utf-8?q?codename_and_lack_of_HTTP_headers_sanitization?=
Date: Thu, 13 Jun 2024 07:49:17 +0000
Message-ID: <315574.c2164885427@nixpkgs.nixlore.dev>
In-Reply-To: <315574@nixpkgs.nixlore.dev>
References: <315574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315574#issuecomment-2164885427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it needs network access. We could hack around it with bwrap or libredirect but that maybe also breaks the next thing.
