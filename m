From: "Nikitf777" <Nikitf777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: remove runtime dependency on .NET SDK
Date: Thu, 09 Jul 2026 20:36:04 +0000
Message-ID: <539798.c4929302801@nixpkgs.nixlore.dev>
In-Reply-To: <539798@nixpkgs.nixlore.dev>
References: <539798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539798#issuecomment-4929302801
X-GitHub-Login: Nikitf777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So you'll now have to include a dotnet sdk in your environment?  What happens if you use `dotnet run nixpkgs#godot-mono` to open a project you'd made before this change?

I'm not sure if I fully understand the question. 
If you have a .NET SDK version, that is required by your project and supported by your version of Godot, installed on your system, then it should just work. In you don't – you have to install the necessary SDK or change the .NET project configuration (and, potentially, C# code if it isn't compatible with this .NET version).
