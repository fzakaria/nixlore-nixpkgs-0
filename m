From: "zoriya" <zoriya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.ICU: avoid conflicts with the system libicucore
Date: Wed, 15 Apr 2026 14:27:52 +0000
Message-ID: <506470.c4252904631@nixpkgs.nixlore.dev>
In-Reply-To: <506470@nixpkgs.nixlore.dev>
References: <506470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506470#issuecomment-4252904631
X-GitHub-Login: zoriya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes `dotnet --info` but not `dotnet run` or some tools (like csharpier). For reasons i can't explain some tools (like roslyn-ls works)
