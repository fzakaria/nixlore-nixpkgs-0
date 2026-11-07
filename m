From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn-berry_3-fetcher: fails to fetch due to Anubis
Date: Sat, 07 Nov 2026 04:48:38 +0000
Message-ID: <584045.c6702439340@nixpkgs.nixlore.dev>
In-Reply-To: <584045@nixpkgs.nixlore.dev>
References: <584045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584045#issuecomment-6702439340
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/7a5919dd47d8ddb07c74127afbaa1f859a93e699/pkgs/build-support/fetchurl/builder.sh#L33

Looks like we do not set a user-agent with fetchgit
