From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolved: filter null values from config
Date: Wed, 29 Jul 2026 08:07:19 +0000
Message-ID: <546801.c5114856057@nixpkgs.nixlore.dev>
In-Reply-To: <546801@nixpkgs.nixlore.dev>
References: <546801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546801#issuecomment-5114856057
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe a null filter in `utils.systemdUtils.lib.settingsToSections` could make sense, but i suspect that function already has too many users to really change it that much now. Not without very extensive testing at least.
