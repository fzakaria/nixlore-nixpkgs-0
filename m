From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-cli: add python3 as build input
Date: Tue, 30 Sep 2025 16:07:50 +0000
Message-ID: <447485.c3352891772@nixpkgs.nixlore.dev>
In-Reply-To: <447485@nixpkgs.nixlore.dev>
References: <447485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447485#issuecomment-3352891772
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes sense - I am so used to using it in a devShell where I have a python available anyway that it hasn't been an issue for me.

Does `python3` also need to be in the `buildInputs` at all if it's also directly inserted into the wrapper?
