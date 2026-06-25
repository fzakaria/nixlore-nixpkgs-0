From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Thu, 25 Jun 2026 08:45:31 +0000
Message-ID: <534821.r4569229497@nixpkgs.nixlore.dev>
In-Reply-To: <534821@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#pullrequestreview-4569229497
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Mostly ok but I'd:
1. remove `programs.bezel` and move its options under `services.bezel`
2. consider making a udev rule package to add to `services.udev.packages` (maybe it's not necessary though)
3. add `bash` and a customizable `extraPrograms` list to the unit's path to prevent file not found errors

(also this was my first review ever so sorry if I marked something wrong)
