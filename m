From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-nextest
Date: Tue, 28 Oct 2025 09:25:44 +0000
Message-ID: <456113.c3455424901@nixpkgs.nixlore.dev>
In-Reply-To: <456113@nixpkgs.nixlore.dev>
References: <456113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456113#issuecomment-3455424901
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (i'm on nixpkgs-unstable though, which has cargo v1.89...iirc 25.05 has 1.86 and the MSRV was bumped, i'm not sure if that's the issue)

The build failure here stems from nixkpgs-unstable. We use `prek`, which is only available on unstable, as part of our dev setup.
