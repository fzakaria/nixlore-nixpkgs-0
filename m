From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/cloud-images: add configFile hooks
Date: Tue, 07 Jul 2026 09:34:47 +0000
Message-ID: <534637.r4643644709@nixpkgs.nixlore.dev>
In-Reply-To: <534637@nixpkgs.nixlore.dev>
References: <534637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534637#pullrequestreview-4643644709
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not the biggest fan of copying option declarations that should semantically be (and stay) identical for each image into each module.

Maybe we could do a shared option, akin to what I did for virtualisation.diskSize?

Meaning, a small module that contains just the option and module implementation for ConfigFile, imported by the specific images.

WDYT?
