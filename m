From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkProtonBinDerivation: init
Date: Thu, 29 Oct 2026 14:15:17 +0000
Message-ID: <580401.r5699191253@nixpkgs.nixlore.dev>
In-Reply-To: <580401@nixpkgs.nixlore.dev>
References: <580401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580401#pullrequestreview-5699191253
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't tested yet, but looks good. We'll probably want to change update scripts so passthru versions can be updated (thinking of cachyos-proton).

Maybe another nice thing would be to have a declarative `user_settings.py`
