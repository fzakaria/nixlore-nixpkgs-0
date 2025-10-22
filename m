From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: migrate applications/audio to by-name/ part 2
Date: Wed, 22 Oct 2025 11:11:56 +0000
Message-ID: <454032.rc2451732308@nixpkgs.nixlore.dev>
In-Reply-To: <454032.rc2448224212@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev> <454032.rc2448224212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032#discussion_r2451732308
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mb/mbrola-voices/package.nix b/pkgs/by-name/mb/mbrola-voices/package.nix

Ah, I missed that the same commit message needs a comma, too:

```diff
-mbrola{-voices}: move to by-name/
+mbrola{,-voices}: move to by-name/
```
