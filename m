From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: set systemd Type to notify-reload when possible
Date: Thu, 27 Aug 2026 12:07:28 +0000
Message-ID: <434262.r5040544898@nixpkgs.nixlore.dev>
In-Reply-To: <434262@nixpkgs.nixlore.dev>
References: <434262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434262#pullrequestreview-5040544898
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please look into the `reloadCommand` and `reloadSignal` as these should cleanup most of these changes.
