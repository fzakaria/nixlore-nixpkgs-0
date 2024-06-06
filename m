From: "m-redding" <m-redding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_.NET_Core_tooling_stops_working_due_to_`=C3=B1`_in_release_?= =?utf-8?q?codename_and_lack_of_HTTP_headers_sanitization?=
Date: Thu, 06 Jun 2024 15:04:10 +0000
Message-ID: <315574.c2152766651@nixpkgs.nixlore.dev>
In-Reply-To: <315574@nixpkgs.nixlore.dev>
References: <315574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315574#issuecomment-2152766651
X-GitHub-Login: m-redding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been released in Azure.Core - https://www.nuget.org/packages/Azure.Core/1.40.0 . On the next Azure.Identity release the package reference to Azure.Core will be upgraded. Until then, you could opt to take a direct reference on Azure.Core 1.40 to hoist up your version.
