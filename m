From: "Nikitf777" <Nikitf777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot-mono: Ships incorrect dotnet-sdk version
Date: Thu, 09 Jul 2026 00:51:07 +0000
Message-ID: <463831.c4920495824@nixpkgs.nixlore.dev>
In-Reply-To: <463831@nixpkgs.nixlore.dev>
References: <463831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463831#issuecomment-4920495824
X-GitHub-Login: Nikitf777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This all could probably be fixed if the godot-mono package didn't have any runtime dependency on .NET SDK, just how it should be. This is what my issue (#539753) is about.
