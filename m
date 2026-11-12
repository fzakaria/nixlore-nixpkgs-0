From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ensure-wrapper-integrity: why it applies to pkgs.writeShellApplication??
Date: Thu, 12 Nov 2026 08:26:24 +0000
Message-ID: <587047.c6818632477@nixpkgs.nixlore.dev>
In-Reply-To: <587047@nixpkgs.nixlore.dev>
References: <587047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587047#issuecomment-6818632477
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`writeShellApplication` is a bash script. This is problematic, as you can inject ANY bash code you want using `$BASH_ENV` variable, bypassing any security checks your script would normally do.
