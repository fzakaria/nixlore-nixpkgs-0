From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zen-browser: init at 1.19.5b
Date: Wed, 25 Mar 2026 19:25:14 +0000
Message-ID: <496647.c4129193709@nixpkgs.nixlore.dev>
In-Reply-To: <496647@nixpkgs.nixlore.dev>
References: <496647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496647#issuecomment-4129193709
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello there, thanks for building the browser on darwin! Would you be interested in helping out on maintaining the browser on darwin? I don't really have a way to test updates and verify all functionality there right now. On another note I switched away from vendoring `surfer.json` now and just hard-coded the config values instead. This requires us to keep an eye on the contents of it but since the values are very unlikely to be changed I think it's fine doing it that way.
