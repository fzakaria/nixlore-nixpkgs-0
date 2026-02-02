From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pandoralauncher: init at 2.7.3
Date: Mon, 02 Feb 2026 11:34:58 +0000
Message-ID: <479811.c3834593775@nixpkgs.nixlore.dev>
In-Reply-To: <479811@nixpkgs.nixlore.dev>
References: <479811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479811#issuecomment-3834593775
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM to me now, only 2 suggestions
- 2.7.3 is the latest version, so we should target it instead
- I often suggest people to add a `meta.changelog` field so automatic updates are easier to review (`https://github.com/Moulberry/PandoraLauncher/releases/tag/v{finalAttrs.version`)
