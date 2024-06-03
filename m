From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_.NET_Core_tooling_stops_working_due_to_`=C3=B1`_in_release_?= =?utf-8?q?codename_and_lack_of_HTTP_headers_sanitization?=
Date: Mon, 03 Jun 2024 20:43:11 +0000
Message-ID: <315574.c2146087572@nixpkgs.nixlore.dev>
In-Reply-To: <315574@nixpkgs.nixlore.dev>
References: <315574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315574#issuecomment-2146087572
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per https://github.com/Azure/azure-sdk-for-net/issues/44300#issuecomment-2145495387, it looks like setting the environment variable `AZURE_TELEMETRY_DISABLED=1` fixes the issue(at least when using the dotnet cli).
Might be worth putting that into the deriviation, or patching it with the setting also mentioned in that comment.
