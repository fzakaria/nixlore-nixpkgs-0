From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: relax disallowedRequisites to disallowedReferences to fix cuda build
Date: Wed, 10 Dec 2025 23:49:19 +0000
Message-ID: <457391.c3639405882@nixpkgs.nixlore.dev>
In-Reply-To: <457391@nixpkgs.nixlore.dev>
References: <457391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457391#issuecomment-3639405882
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@carlthome please also do report your nixpkgs revision and the output of `nix why-depends --precise $firefoxOutput $nvccOutput`
