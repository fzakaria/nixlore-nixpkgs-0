From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angle: darwin support
Date: Mon, 18 Aug 2025 09:40:44 +0000
Message-ID: <434303.c3195925659@nixpkgs.nixlore.dev>
In-Reply-To: <434303@nixpkgs.nixlore.dev>
References: <434303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434303#issuecomment-3195925659
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure is apparently sandbox related, and I managed to fix it with `patchShebangs`. (Though I'm not sure what causes the sandbox to error there.)
