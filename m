From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sabnzbd: add secretValues option
Date: Mon, 06 Jul 2026 16:24:27 +0000
Message-ID: <538189.c4895139955@nixpkgs.nixlore.dev>
In-Reply-To: <538189@nixpkgs.nixlore.dev>
References: <538189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538189#issuecomment-4895139955
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless there are objections, I'd like to merge this soon (and backport) so that there's an upgrade path for people that already have per-secret handling and are not interested in mixing secrets and configuration (secretFiles option).

(The sabnzbd module currently prints an eval warning when not using settings/secretFiles, which motivated this PR.)

I think the long term solution is upstream involvement, but anyone's free to suggest other secret handling interfaces in the meantime.
