From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: synchronize config sync yamls from src into drupal state dir
Date: Fri, 10 Apr 2026 15:13:59 +0000
Message-ID: <508427.c4224761161@nixpkgs.nixlore.dev>
In-Reply-To: <508427@nixpkgs.nixlore.dev>
References: <508427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508427#issuecomment-4224761161
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps, as an improvements later, we could check the availability of `configRoot` inside the script only so we reduce the amount of checks.
