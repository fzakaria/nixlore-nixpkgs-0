From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_.NET_Core_tooling_stops_working_due_to_`=C3=B1`_in_release_?= =?utf-8?q?codename_and_lack_of_HTTP_headers_sanitization?=
Date: Sun, 09 Jun 2024 20:45:18 +0000
Message-ID: <315574.c2156782626@nixpkgs.nixlore.dev>
In-Reply-To: <315574@nixpkgs.nixlore.dev>
References: <315574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315574#issuecomment-2156782626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As per [Azure/azure-sdk-for-net#44300 (comment)](https://github.com/Azure/azure-sdk-for-net/issues/44300#issuecomment-2145495387), it looks like setting the environment variable `AZURE_TELEMETRY_DISABLED=1` fixes the issue(at least when using the dotnet cli). Might be worth putting that into the deriviation, or patching it with the setting also mentioned in that comment.

At least for the dotnet update scripts, that isn't working and still failing with the rather misleading error ``error NU1301: Unable to load the service index for source https://api.nuget.org/v3/index.json`` unless I change the release name.
