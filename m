From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracearr: init at 2.5.1
Date: Thu, 05 Feb 2026 21:17:11 +0000
Message-ID: <486972.c3856263882@nixpkgs.nixlore.dev>
In-Reply-To: <486972@nixpkgs.nixlore.dev>
References: <486972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486972#issuecomment-3856263882
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hashes match, derivation builds, when I run it it just says
```
file:///nix/store/dm8719alqz5wny0jw7y8xznyyja1rzcs-tracearr-1.4.12/lib/tracearr/apps/server/dist/db/client.js:10
    throw new Error('DATABASE_URL environment variable is required');
```
Even if I set the env var (to a nonsense value). Is this expected?
