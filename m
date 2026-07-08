From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: fix MinGW atomic runtime bootstrap
Date: Wed, 08 Jul 2026 17:58:44 +0000
Message-ID: <539430.c4917700528@nixpkgs.nixlore.dev>
In-Reply-To: <539430@nixpkgs.nixlore.dev>
References: <539430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539430#issuecomment-4917700528
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linking #506348 for previous discussion. not familiar with Windows at all but the point of putting libatomic into a DSO is to ensure that the global state is unique in the process, so unless the platform is statically linked a DSO is the only safe choice (or so I thought). why is omitting the DSO safe here?
