From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix tmpfiles errors when mount is noatime
Date: Tue, 26 May 2026 08:27:57 +0000
Message-ID: <523026.c4542118332@nixpkgs.nixlore.dev>
In-Reply-To: <523026@nixpkgs.nixlore.dev>
References: <523026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523026#issuecomment-4542118332
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is there a general preference in nixpkgs with regard to vendoring vs fetching files?

this _could_ be done via

```nix
fetchpatch2 {
  url = "https://github.com/systemd/systemd/commit/df45055942330fcd2b77389e449905e7f6ca34ec.patch?full_index=1";
  hash = "sha256-1HfIXVaidXdgPO5tZAjd7xJoWM7Ui+xgf8lnq0KU/5g=";
}
```
