From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open 5GS WebUI uses a hard-coded JWT signing key
Date: Wed, 09 Sep 2026 22:25:19 +0000
Message-ID: <482207.c5609576657@nixpkgs.nixlore.dev>
In-Reply-To: <482207@nixpkgs.nixlore.dev>
References: <482207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482207#issuecomment-5609576657
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the open5gs webui generates a random JWT secret at startup as of 2.7.7 (see webui/server/ensure-secret.js) so there's no hard-coded key in 2.8.0
