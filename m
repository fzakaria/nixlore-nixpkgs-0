From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: actually eliminate costs if no containers are used
Date: Tue, 29 Jul 2025 23:46:00 +0000
Message-ID: <427001.c3134404408@nixpkgs.nixlore.dev>
In-Reply-To: <427001@nixpkgs.nixlore.dev>
References: <427001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427001#issuecomment-3134404408
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would break the workflow of people using imperative NixOS containers as this module is pulling it into `systemPackages`.

I'm not against changing this default, but it would at least require:
- Guarding it by `stateVersion` to not break existing setups
- Adding release notes

And also be posted to https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574.
