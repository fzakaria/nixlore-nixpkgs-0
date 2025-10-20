From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asterisk: drop v18, bump asterisk-lts and asterisk alias, add v23
Date: Mon, 20 Oct 2025 06:43:44 +0000
Message-ID: <453553.c3420771716@nixpkgs.nixlore.dev>
In-Reply-To: <453553@nixpkgs.nixlore.dev>
References: <453553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453553#issuecomment-3420771716
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ asterisk-module-sccp no longer builds on asterisk >=21. https://github.com/chan-sccp/chan-sccp/issues/609. I marked it as broken, but maybe it should default to using asterisk-stable for now?
