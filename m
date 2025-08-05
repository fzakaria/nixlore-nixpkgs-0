From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: add FHS support
Date: Tue, 05 Aug 2025 16:10:36 +0000
Message-ID: <431116.c3155763279@nixpkgs.nixlore.dev>
In-Reply-To: <431116@nixpkgs.nixlore.dev>
References: <431116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431116#issuecomment-3155763279
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see your points, but I personally am still sceptical if we should really maintain this as part of Nixpkgs. I think this would be a fantastic thing to have as part of a Flake that builds on top of the packages nixpkgs. That way it would also be much easier to manage the different environments and needs for different IDEs and use cases.
