From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-client: init at 26.7.0
Date: Mon, 06 Apr 2026 17:03:48 +0000
Message-ID: <506686.c4193692334@nixpkgs.nixlore.dev>
In-Reply-To: <506686@nixpkgs.nixlore.dev>
References: <506686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506686#issuecomment-4193692334
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will conflict with #506652 so let's wait until that is merged

It doesn't, I just copied a few lines from there, so I can test actual-client after that PR is merged (client inherits server's `nativeBuildInputs`)

EDIT: reverted those changes, since #506652 only touches Darwin, and this PR does not support it
