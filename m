From: "Thomasdezeeuw" <Thomasdezeeuw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration: 100% cpu usage
Date: Fri, 05 Jun 2026 08:48:05 +0000
Message-ID: <527469.c4629739825@nixpkgs.nixlore.dev>
In-Reply-To: <527469@nixpkgs.nixlore.dev>
References: <527469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527469#issuecomment-4629739825
X-GitHub-Login: Thomasdezeeuw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem might be in the following code:  https://github.com/NixOS/nixpkgs/blob/6b316287bae2ee04c9b93c8c858d930fd07d7338/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs#L1082

It doesn't seem to handle the possible error and instead keeps looping and trying again.
