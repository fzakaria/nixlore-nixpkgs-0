From: "ethnt" <ethnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracearr: init at 2.5.1
Date: Fri, 06 Feb 2026 03:14:16 +0000
Message-ID: <486972.c3857705706@nixpkgs.nixlore.dev>
In-Reply-To: <486972@nixpkgs.nixlore.dev>
References: <486972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486972#issuecomment-3857705706
X-GitHub-Login: ethnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth Added the `mainProgram`: unfortunately, there does not seem to be a changelog for Tracearr anywhere that I can find.

> Hashes match, derivation builds, when I run it it just says
> 
> ```
> file:///nix/store/dm8719alqz5wny0jw7y8xznyyja1rzcs-tracearr-1.4.12/lib/tracearr/apps/server/dist/db/client.js:10
>     throw new Error('DATABASE_URL environment variable is required');
> ```

This is correct. When I run with the environment variable I get a different error (about migrations not being able to run), so it is seemingly working as intended.

I've also added a check phase, and it's working as expected.
