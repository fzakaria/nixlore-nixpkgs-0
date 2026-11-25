From: "yswtrue" <yswtrue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rakazo: init at 0.16.0
Date: Wed, 25 Nov 2026 11:54:09 +0000
Message-ID: <592919.c7161655672@nixpkgs.nixlore.dev>
In-Reply-To: <592919@nixpkgs.nixlore.dev>
References: <592919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592919#issuecomment-7161655672
X-GitHub-Login: yswtrue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @avlnoir — both points are addressed in the updated branch:

- maintainer addition is now its own commit `8000594b` (`maintainers: add yswtrue`)
- the bundled updater is disabled with the upstream-supported switch, exported from the FHS profile (`profile = ''export RAKAZO_DISABLE_AUTO_UPDATE=1''`); checked that `RAKAZO_DISABLE_AUTO_UPDATE` exists in the shipped `app.asar` and that the generated `/etc/profile` carries the export

Rebuilt and revalidated locally; CI is running again.
