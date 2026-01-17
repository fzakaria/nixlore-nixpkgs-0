From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: fix CS7035 error in azure-activedirectory-identitymodel for .NET 9
Date: Sat, 17 Jan 2026 18:50:32 +0000
Message-ID: <480750.c3764204763@nixpkgs.nixlore.dev>
In-Reply-To: <480750@nixpkgs.nixlore.dev>
References: <480750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480750#issuecomment-3764204763
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough. Thanks for the back and forth.

I pulled only the 9.0 SDK and VMR patches from your change set (January DotNet release) in https://github.com/NixOS/nixpkgs/pull/480189/commits and that was enough to fix me up. So, I think this change is unnecessary. But, I still think it'd be good to have some logic like this in `nixpkgs` in the future. Because, failing to build because a digit in the version string is bigger than 65536 is really stupid, imo. Not saying it's your fault (this seems to be an issue with $MSFT .NET teams not being internally consistent). But, it shouldn't block `nixpkgs` from updating.
