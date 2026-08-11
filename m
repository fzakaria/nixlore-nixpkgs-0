From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDunePackage: use final version in name
Date: Tue, 11 Aug 2026 10:14:48 +0000
Message-ID: <551293.c5251825668@nixpkgs.nixlore.dev>
In-Reply-To: <551293@nixpkgs.nixlore.dev>
References: <551293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551293#issuecomment-5251825668
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But will this trigger a lot of rebuilds?

About 42. Only the derivations that override the version attribute are affected (in nixpkgs: `yojson_2` and `cohttp_5_3`).
