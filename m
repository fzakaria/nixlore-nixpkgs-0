From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_.NET_Core_tooling_stops_working_due_to_`=C3=B1`_in_release_?= =?utf-8?q?codename_and_lack_of_HTTP_headers_sanitization?=
Date: Sun, 02 Jun 2024 18:17:38 +0000
Message-ID: <315574.c2143976395@nixpkgs.nixlore.dev>
In-Reply-To: <315574@nixpkgs.nixlore.dev>
References: <315574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315574#issuecomment-2143976395
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe there's nothing we can do here ourselves, instead it seems to be a problem with the upstream tool not accounting for this.

In this case I think it'd be be better to open an issue on the msgraph-cli repo so they can work on it.
