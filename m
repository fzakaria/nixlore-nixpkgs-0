From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: old notification config files aren't removed
Date: Wed, 05 Nov 2025 00:26:06 +0000
Message-ID: <458206.c3488546716@nixpkgs.nixlore.dev>
In-Reply-To: <458206@nixpkgs.nixlore.dev>
References: <458206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458206#issuecomment-3488546716
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm.. fair enough, we could add a "cleanup" step first which wipes everything under `/etc/crowdsec/notifications/` before adding the new files. Any opinions on this approach?
