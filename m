From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: add fullAccessHomeservers option
Date: Tue, 20 Oct 2026 09:43:23 +0000
Message-ID: <576264.c6288108006@nixpkgs.nixlore.dev>
In-Reply-To: <576264@nixpkgs.nixlore.dev>
References: <576264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576264#issuecomment-6288108006
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Be aware of https://github.com/NixOS/nixpkgs/pull/548367. Personally I think adding more custom module options is the wrong direction, but probably an acceptable stopgap.

Either way, please update the test to use this new option, it currently bypasses the module to set the env var on the systemd service directly.
