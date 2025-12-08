From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gale
Date: Mon, 08 Dec 2025 01:07:32 +0000
Message-ID: <468830.c3624033031@nixpkgs.nixlore.dev>
In-Reply-To: <468830@nixpkgs.nixlore.dev>
References: <468830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468830#issuecomment-3624033031
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is upstream. 

The error states a version mismatch of tauri between the pnpm and cargo deps. As in, they both have a package called tauri, and they need to be the same version for it to build.

Here is the Cargo.lock part: https://github.com/Kesomannen/gale/blob/16603e3f38158ab09f7181da71854d71d7a9927a/src-tauri/Cargo.lock#L5725

Here is the pnpm-lock.yaml part: https://github.com/Kesomannen/gale/blob/16603e3f38158ab09f7181da71854d71d7a9927a/pnpm-lock.yaml#L13
