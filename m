From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polkit: reload instead of restart on system path change
Date: Thu, 10 Dec 2026 19:49:11 +0000
Message-ID: <600279.r6287100323@nixpkgs.nixlore.dev>
In-Reply-To: <600279@nixpkgs.nixlore.dev>
References: <600279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600279#pullrequestreview-6287100323
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> reloading the following units: dbus-broker.service, polkit.service

Amazing. No more entering password twice for `nh os switch` (once for switch, once for bootloader after persistent auth was eaten).

Polkit seems to support reloading (https://github.com/polkit-org/polkit/pull/495), so this does make sense to me.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
