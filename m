From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: fix CS7035 error in azure-activedirectory-identitymodel for .NET 9
Date: Sat, 17 Jan 2026 14:03:18 +0000
Message-ID: <480750.c3763829113@nixpkgs.nixlore.dev>
In-Reply-To: <480750@nixpkgs.nixlore.dev>
References: <480750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480750#issuecomment-3763829113
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it landed in `release-25.11` but not yet in `nixos-25.11`. What's the difference between both of those branches (in terms of release cadence but also functionality)? I seem to remember there used to be `nixos-YY.MM` and `nixpkgs-YY.mm` but I don't see `nixpkgs-25.11`, now (but I do see `nixpkgs-25.11-darwin`. So, maybe `release-25.11` is the new naming convention for `nixpkgs-YY.MM` releases (packages are updated more frequently, but it's not recommended/tested to define NixOS configurations based on those branches)?
