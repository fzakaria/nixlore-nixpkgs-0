From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiomatch: init at 0.2.2
Date: Fri, 12 Sep 2025 15:44:57 +0000
Message-ID: <442049.c3285794117@nixpkgs.nixlore.dev>
In-Reply-To: <442049@nixpkgs.nixlore.dev>
References: <442049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442049#issuecomment-3285794117
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will fail whenever you attempt to do anything that involves chromaprint since it is not patched to run it from the nix store.
