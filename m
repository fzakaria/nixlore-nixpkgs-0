From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot-mono: Ships incorrect dotnet-sdk version
Date: Tue, 02 Dec 2025 12:50:50 +0000
Message-ID: <463831.c3601875171@nixpkgs.nixlore.dev>
In-Reply-To: <463831@nixpkgs.nixlore.dev>
References: <463831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463831#issuecomment-3601875171
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry, I misunderstood what the test does.  It looks like it simply adds `dotnet-sdk_alt` to `nativeBuildInputs`.

What happens if you run godot in a shell with the correct SDK in PATH, e.g. `nix shell nixpkgs#godot-mono nixpkgs#dotnet-sdk_9`?
