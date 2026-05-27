From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: composefs
Date: Wed, 27 May 2026 11:52:57 +0000
Message-ID: <524816.c4554249548@nixpkgs.nixlore.dev>
In-Reply-To: <524816@nixpkgs.nixlore.dev>
References: <524816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524816#issuecomment-4554249548
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be fixed by https://github.com/composefs/composefs/pull/415, but there hasn't been a release of composefs since that was merged.

We can probably patch it using https://github.com/composefs/composefs/commit/b3cb176a771386081c993e29ae42e77dabe5a577.patch, even though hydra should be able to build and cache it successfully.
