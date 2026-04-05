From: "omarjatoi" <omarjatoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: switch to binary distribution from GCS
Date: Sun, 05 Apr 2026 12:47:12 +0000
Message-ID: <506671.c4188839538@nixpkgs.nixlore.dev>
In-Reply-To: <506671@nixpkgs.nixlore.dev>
References: <506671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506671#issuecomment-4188839538
X-GitHub-Login: omarjatoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup @bmillwood is right, `claude-code-bin` uses the binary distribution from GCS. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/cl/claude-code-bin/package.nix#L17. I'm supportive of defaulting `claude-code` to use the binary distribution though. I wonder what the best way to go about consolidating the two packages is, unless there's a good reason to keep the NPM registry package as well.
