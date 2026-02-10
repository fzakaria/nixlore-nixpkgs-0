From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/azure-image: add additionalSize option
Date: Tue, 10 Feb 2026 19:31:02 +0000
Message-ID: <485252.r3781083063@nixpkgs.nixlore.dev>
In-Reply-To: <485252@nixpkgs.nixlore.dev>
References: <485252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485252#pullrequestreview-3781083063
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We already have a few other `additionalSpace` options, e.g. in proxmo-image, virtualbox-image, qemu
 ...

Ideally those should be unified IMO so that users could i.e. say "My appliance needs X megabytes of free disk space" once and build images for different providers/platforms for it. Similar to how `virtualisation.diskSpace` works.

At least, a new option should be consistent with existing `additionalSpace` options, that are strings with unit suffixes (e.g. "10M" instead of mebibytes. Small inconsistencies hurt more than integers bring benefits here imo
