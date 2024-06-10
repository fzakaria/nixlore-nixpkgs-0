From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_.NET_Core_tooling_stops_working_due_to_`=C3=B1`_in_release_?= =?utf-8?q?codename_and_lack_of_HTTP_headers_sanitization?=
Date: Mon, 10 Jun 2024 17:06:04 +0000
Message-ID: <315574.c2158886489@nixpkgs.nixlore.dev>
In-Reply-To: <315574@nixpkgs.nixlore.dev>
References: <315574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315574#issuecomment-2158886489
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the .NET CLI I've opened the bug NuGet/Home#13531 and once this is fixed we'll need to update the .NET binaries to fix this.

Patching isn't possible outside of source builds and the source builds currently don't have the latest SDK version unless for .NET 9 which is still in preview.
