From: "Nikitf777" <Nikitf777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: remove runtime dependency on .NET SDK
Date: Fri, 10 Jul 2026 18:12:32 +0000
Message-ID: <539798.c4938225303@nixpkgs.nixlore.dev>
In-Reply-To: <539798@nixpkgs.nixlore.dev>
References: <539798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539798#issuecomment-4938225303
X-GitHub-Login: Nikitf777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does this work? Does it expect the project to have a global.json with the SDK version, or is it configured in godot somehow?

Yes, it uses global.json. Godot creates a normal .NET project and builds it with the `dotnet` CLI.
