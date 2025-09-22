From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-compass: 1.46.0 -> 1.46.11
Date: Mon, 22 Sep 2025 17:30:03 +0000
Message-ID: <435779.c3320355788@nixpkgs.nixlore.dev>
In-Reply-To: <435779@nixpkgs.nixlore.dev>
References: <435779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435779#issuecomment-3320355788
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alright, so restructuring the package to add darvin support actually broke the autoupdate. We'll have to look into getting this up again :).

Yesss, that's why I want to refactor it into a single file. I tried fixing the update script, but the separate platform files were causing issues. That’s why I refactored everything into a single file and also fix the update script.

> mongodb-compass: refactor into a single file, add updateScript
> mongodb-compass: 1.46.0 -> 1.46.8
