From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: add FHS support
Date: Tue, 05 Aug 2025 09:11:10 +0000
Message-ID: <431116.r3087319193@nixpkgs.nixlore.dev>
In-Reply-To: <431116@nixpkgs.nixlore.dev>
References: <431116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431116#pullrequestreview-3087319193
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your contribution!

I'm not really sure this is a good idea though. The packages in the FHS seem pretty arbitrary, it seems to be mostly just C# tooling, which would only really be relevant for Rider.

The best approach to using the IDEs is part of a Nix dev shell, I don't think we can really maintain FHS environments here in nixpkgs that would really be beneficial and not just a pain to maintain.

I'm against going forward with this, but am open for other input, I'm also far from a Nix/nixpkgs expert!
