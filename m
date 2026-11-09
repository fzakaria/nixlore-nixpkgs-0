From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lito: init at 0.8.8
Date: Mon, 09 Nov 2026 22:25:38 +0000
Message-ID: <585553.c6753110169@nixpkgs.nixlore.dev>
In-Reply-To: <585553@nixpkgs.nixlore.dev>
References: <585553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585553#issuecomment-6753110169
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking pulling from src/deps.json directly if possible that way you have minimal things to change between releases. If you do it this way though then a custom update script that copies over dep.json would be good
