From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot-mono: Ships incorrect dotnet-sdk version
Date: Mon, 01 Dec 2025 17:54:51 +0000
Message-ID: <463831.c3598049451@nixpkgs.nixlore.dev>
In-Reply-To: <463831@nixpkgs.nixlore.dev>
References: <463831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463831#issuecomment-3598049451
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this what the `sdk-override` test is testing?  

`godot-mono.override { dotnet-sdk = dotnet-sdk_9; }`

Does this work?
