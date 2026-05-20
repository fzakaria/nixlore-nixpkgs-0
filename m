From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] flightgear: flightgear: 2024.1.5 -> 2024.1.6-rc1; modernization
Date: Wed, 20 May 2026 01:45:29 +0000
Message-ID: <522052.c4493769010@nixpkgs.nixlore.dev>
In-Reply-To: <522052@nixpkgs.nixlore.dev>
References: <522052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522052#issuecomment-4493769010
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greetings @philocalyst 

can we ensure commits are atomic ( eg still evaluate/build ) eg currently moving fgdata to passthu is not atomic

try squashing commits grouped by attribute, except for maintainer addition
