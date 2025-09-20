From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uradvd: 0-unstable-2025-08-16 -> r26-1e64364d
Date: Sat, 20 Sep 2025 01:44:53 +0000
Message-ID: <443901.c3314382998@nixpkgs.nixlore.dev>
In-Reply-To: <443901@nixpkgs.nixlore.dev>
References: <443901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443901#issuecomment-3314382998
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage the version is now ensured in the passthru.tests again.
This ensures the packaged binary reports the same version as specified in the `package.nix`.

@liberodark I removed the updatescript code again, as it won't work unless the author changes his mind about the usefulness of git tags for versioning, I hope you don't mind.
