From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] nixos/pam: add rule for `pam_umask`
Date: Sun, 11 Jan 2026 20:29:06 +0000
Message-ID: <479119.c3735711746@nixpkgs.nixlore.dev>
In-Reply-To: <479119@nixpkgs.nixlore.dev>
References: <479119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479119#issuecomment-3735711746
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't change any defaults, so IMO it's safe to backport.

However, should the new option be announced in some changelog? (Are there even changelogs for the stable branch in between major releases?)
