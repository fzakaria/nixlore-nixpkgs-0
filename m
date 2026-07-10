From: "Nikitf777" <Nikitf777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: remove runtime dependency on .NET SDK
Date: Fri, 10 Jul 2026 18:17:34 +0000
Message-ID: <539798.c4938264211@nixpkgs.nixlore.dev>
In-Reply-To: <539798@nixpkgs.nixlore.dev>
References: <539798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539798#issuecomment-4938264211
X-GitHub-Login: Nikitf777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*but global.json is optional just like in other .NET projects. Use can use just `TargetFramework` in `.csproj`, if you only care about the major version.
