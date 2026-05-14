From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntsync: new module for improved wine/proton sync compat, enabled by default with Steam
Date: Thu, 14 May 2026 18:11:28 +0000
Message-ID: <516311.c4453428736@nixpkgs.nixlore.dev>
In-Reply-To: <516311@nixpkgs.nixlore.dev>
References: <516311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516311#issuecomment-4453428736
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I brought this up on Matrix, but I think the way to make this module actually useful is to add a second option that enables ntsync _when available_, and then set the Steam and other modules to enable that one. This way, people on all kernels will automatically get the best experience without weird module load errors.

Meaning what exactly? From what I understand you mean you want a hidden option that other modules can enable that can enable loading ntsync loading for that application e.g, steam, but the user has to have this module enabled for that to work?
