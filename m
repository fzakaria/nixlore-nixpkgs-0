From: "kacper-uminski" <kacper-uminski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codechecker: Split base components out into unwrapped package
Date: Thu, 15 Oct 2026 19:05:37 +0000
Message-ID: <541962.c6200096933@nixpkgs.nixlore.dev>
In-Reply-To: <541962@nixpkgs.nixlore.dev>
References: <541962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541962#issuecomment-6200096933
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This LGTM, but is the crash still present?

It was fixed by switching to python 3.13. Codechecker crashes on 3.14. They are aware of it upstream in [this](https://github.com/Ericsson/codechecker/issues/4773) issue.
